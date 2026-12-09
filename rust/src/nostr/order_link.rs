//! `mostro:` order links: reading one, and finding the order it points at.
//!
//! A node publishes every pending order with a `source` tag that points back
//! to it (mostro `src/nip33.rs`, `create_source_tag`):
//!
//! ```text
//! mostro:<order-id>?relays=<relay>,<relay>&mostro=<node pubkey>
//! ```
//!
//! Nostr clients that render NIP-69 orders show it as a link, and the OS
//! hands it to this app. `mostro=` came later (mostro#678): a link without it
//! belongs to the active node, as it did in v1.
//!
//! Nothing in a link is taken on its word. The order is the newest revision
//! of the Kind 38383 event that the node signed for exactly that order id,
//! and the relays the link names are asked through a client of their own
//! that lives for one lookup: they never join the pool, so a link can
//! neither add relays to the user's list nor get the long-lived
//! subscriptions (`nostr::live_subs`) issued on them.

use anyhow::{anyhow, bail, Result};
use futures_util::future::join;
use futures_util::{stream, Stream, StreamExt};
use nostr_sdk::prelude::*;

use crate::nostr::first_answer::{newest_answer, replaceable_rank};
use crate::nostr::order_events::{trade_order_filter, KIND_ORDER};
use crate::nostr::relay_list::normalize_relay_url;
use crate::rt::time::{sleep, Duration, Instant};
use std::net::{IpAddr, Ipv4Addr};

/// The scheme of an order link.
pub const ORDER_LINK_SCHEME: &str = "mostro";

/// Relays read from one link at most. A node lists the handful it publishes
/// to; the cap bounds the connections a hostile link can make us open.
pub const MAX_LINK_RELAYS: usize = 8;

/// How long the relays get to answer, the same budget as the other one-shot
/// reads of a node's events (`fetch_mostro_instance_tags`).
pub const LOOKUP_TIMEOUT: Duration = Duration::from_secs(10);

/// How long the lookup keeps listening after the first copy, for a relay
/// slower to answer that may hold a newer revision: a link's relays are
/// connected cold, so they answer after the pool's warm ones. The lookup ends
/// sooner once every relay has answered; only a slow or silent one costs this
/// wait, never more than [`LOOKUP_TIMEOUT`] in all.
const ANSWER_GRACE: Duration = Duration::from_secs(3);

/// How often the lookup looks again at a relay it waits for.
const RECONNECT_POLL: Duration = Duration::from_millis(100);

/// What a `mostro:` link says, checked for shape. Nothing here is known to
/// exist until [`find_order_event`] finds it.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct OrderLink {
    /// The daemon's order UUID, in its canonical lower-case hyphenated form.
    pub order_id: String,
    /// The link's relays that may be asked ([`is_public_relay`]), normalized,
    /// de-duplicated, at most [`MAX_LINK_RELAYS`].
    pub relays: Vec<String>,
    /// The node that published the order, when the link names it.
    pub node: Option<PublicKey>,
}

impl OrderLink {
    /// Reads `raw` as an order link.
    ///
    /// Lenient about what clients do to a link on its way here — case, a
    /// `//` after the scheme, a trailing slash, percent-encoding, a relay
    /// that is not a public `wss://` URL (dropped) — and strict about what decides
    /// which order is shown: the order id must be a UUID and a `mostro=` that
    /// is present must be a public key. A link whose node cannot be read is
    /// broken, not a link to the active node.
    ///
    /// **Errors**: `InvalidOrderLink` with the reason.
    pub fn parse(raw: &str) -> Result<Self> {
        let url = Url::parse(raw.trim()).map_err(|e| anyhow!("InvalidOrderLink: {e}"))?;
        if url.scheme() != ORDER_LINK_SCHEME {
            bail!("InvalidOrderLink: scheme is {:?}", url.scheme());
        }
        // `mostro:<id>` keeps the id in the path; `mostro://<id>` in the host.
        let id = match url.host_str() {
            Some(host) => format!("{host}{}", url.path()),
            None => url.path().to_string(),
        };
        let order_id = uuid::Uuid::parse_str(id.trim_matches('/'))
            .map_err(|_| anyhow!("InvalidOrderLink: order id {id:?} is not a UUID"))?
            .hyphenated()
            .to_string();

        let mut relays: Vec<String> = Vec::new();
        let mut node = None;
        for (key, value) in url.query_pairs() {
            match key.as_ref() {
                "relays" => {
                    let public = value
                        .split(',')
                        .filter_map(normalize_relay_url)
                        .filter(|relay| is_public_relay(relay));
                    for relay in public {
                        if relays.len() < MAX_LINK_RELAYS && !relays.contains(&relay) {
                            relays.push(relay);
                        }
                    }
                }
                "mostro" => {
                    let key = parse_node(&value).ok_or_else(|| {
                        anyhow!("InvalidOrderLink: node {value:?} is not a public key")
                    })?;
                    node = Some(key);
                }
                _ => {}
            }
        }

        Ok(Self {
            order_id,
            relays,
            node,
        })
    }

    /// The link's relays that `pool_relays` does not already hold, compared
    /// in normalized form.
    pub fn relays_outside(&self, pool_relays: &[String]) -> Vec<String> {
        let in_pool: Vec<String> = pool_relays
            .iter()
            .filter_map(|url| normalize_relay_url(url))
            .collect();
        self.relays
            .iter()
            .filter(|relay| !in_pool.contains(relay))
            .cloned()
            .collect()
    }
}

/// Whether a link may make us connect to `relay`: TLS, to a host on the public
/// internet. A link is anyone's to write, and it is looked up before the user
/// has said anything, so a relay on the user's own machine or network would
/// make a link a way to knock on it. A node publishes on public relays; one
/// on a private network (a test setup) is still reached through the pool.
fn is_public_relay(relay: &str) -> bool {
    use nostr::types::url::Host;

    let Ok(url) = Url::parse(relay) else {
        return false;
    };
    if url.scheme() != "wss" {
        return false;
    }
    match url.host() {
        Some(Host::Domain(domain)) => {
            let domain = domain.trim_end_matches('.').to_ascii_lowercase();
            domain.contains('.')
                && !domain.ends_with(".localhost")
                && !domain.ends_with(".local")
                && !domain.ends_with(".internal")
        }
        Some(Host::Ipv4(ip)) => is_public_ip(ip.into()),
        Some(Host::Ipv6(ip)) => is_public_ip(ip.into()),
        None => false,
    }
}

/// Whether `ip` is on the public internet: not loopback, private,
/// link-local, shared (RFC 6598), unspecified, broadcast or documentation,
/// in either family.
fn is_public_ip(ip: IpAddr) -> bool {
    fn public_v4(ip: Ipv4Addr) -> bool {
        let [a, b, ..] = ip.octets();
        let shared = a == 100 && (64..128).contains(&b); // RFC 6598
        !(ip.is_private()
            || ip.is_loopback()
            || ip.is_link_local()
            || ip.is_unspecified()
            || ip.is_broadcast()
            || ip.is_documentation()
            || shared)
    }

    match ip {
        IpAddr::V4(v4) => public_v4(v4),
        IpAddr::V6(v6) => match v6.to_ipv4_mapped() {
            Some(v4) => public_v4(v4),
            None => {
                !(v6.is_loopback()
                    || v6.is_unspecified()
                    || v6.is_unique_local()
                    || v6.is_unicast_link_local())
            }
        },
    }
}

/// How long one relay name may take to resolve before it is dropped.
#[cfg(not(target_arch = "wasm32"))]
const RESOLVE_TIMEOUT: Duration = Duration::from_secs(2);

/// The relays among `relays` whose name resolves to public addresses only
/// ([`is_public_ip`]). [`is_public_relay`] reads a name as text, and any name
/// can be pointed at the user's own network, so each is resolved before the
/// lookup connects to it. A name that does not resolve in time is dropped.
///
/// Not airtight: the client resolves the name again when it connects, so a
/// name that changes its answer in between (DNS rebinding) gets through.
/// Pinning the checked address would take a WebSocket transport of our own.
/// What it does stop is a name that simply points at a private address.
#[cfg(not(target_arch = "wasm32"))]
pub async fn resolving_publicly(relays: Vec<String>) -> Vec<String> {
    let checks = relays
        .into_iter()
        .map(|relay| async move { resolves_publicly(&relay).await.then_some(relay) });
    futures_util::future::join_all(checks)
        .await
        .into_iter()
        .flatten()
        .collect()
}

/// The web has no DNS lookup of its own: the browser resolves the name when
/// it connects, and only [`is_public_relay`]'s reading of it applies.
#[cfg(target_arch = "wasm32")]
pub async fn resolving_publicly(relays: Vec<String>) -> Vec<String> {
    relays
}

#[cfg(not(target_arch = "wasm32"))]
async fn resolves_publicly(relay: &str) -> bool {
    use nostr::types::url::Host;

    let Ok(url) = Url::parse(relay) else {
        return false;
    };
    let Some(port) = url.port_or_known_default() else {
        return false;
    };
    let domain = match url.host() {
        Some(Host::Domain(domain)) => domain.to_string(),
        Some(Host::Ipv4(ip)) => return is_public_ip(ip.into()),
        Some(Host::Ipv6(ip)) => return is_public_ip(ip.into()),
        None => return false,
    };
    match tokio::time::timeout(RESOLVE_TIMEOUT, tokio::net::lookup_host((domain, port))).await {
        Ok(Ok(addresses)) => {
            let addresses: Vec<IpAddr> = addresses.map(|address| address.ip()).collect();
            !addresses.is_empty() && addresses.into_iter().all(is_public_ip)
        }
        Ok(Err(e)) => {
            log::debug!("[order-link] relay {relay} does not resolve: {e}");
            false
        }
        Err(_) => {
            log::debug!("[order-link] relay {relay} took too long to resolve");
            false
        }
    }
}

/// A node's public key as a link writes it: 64 hex characters, as the daemon
/// does, or an `npub`. Stricter than `PublicKey::parse`, which also reads a
/// key with bytes trailing it.
fn parse_node(value: &str) -> Option<PublicKey> {
    let value = value.trim();
    if value.len() == 64 && value.bytes().all(|b| b.is_ascii_hexdigit()) {
        PublicKey::from_hex(value).ok()
    } else if value.starts_with("npub1") {
        PublicKey::from_bech32(value).ok()
    } else {
        None
    }
}

/// The newest revision of `order_id`'s Kind 38383 event that `node` signed.
///
/// Asks `pool` — the app's client, when it has one — and `extra_relays`,
/// through a short-lived client of their own, at once. Each relay is asked
/// on its own, and again once it is back if it drops before answering
/// ([`answers_from_relay`]). A relay is not trusted to honour the filter: author,
/// kind and `d` tag are checked again here (nostr-sdk has already checked the
/// signature). Returns on the first copy plus [`ANSWER_GRACE`], or `None` once
/// every relay answered, or [`LOOKUP_TIMEOUT`] passed, without one.
///
/// `extra_relays` must not hold the pool's own relays: those would be asked
/// twice, over a second connection ([`OrderLink::relays_outside`]).
pub async fn find_order_event(
    pool: Option<&Client>,
    extra_relays: &[String],
    node: &PublicKey,
    order_id: &str,
) -> Option<Event> {
    let filter = trade_order_filter(node, order_id);
    let deadline = Instant::now() + LOOKUP_TIMEOUT;

    // Both sent at once: neither waits on the other's relays.
    let ask_pool = async {
        match pool {
            Some(client) => answers_from(client, &filter, deadline).await,
            None => stream::empty().boxed(),
        }
    };
    let ask_link = async {
        let client = lookup_client(extra_relays).await;
        let events = match &client {
            Some(client) => answers_from(client, &filter, deadline).await,
            None => stream::empty().boxed(),
        };
        (client, events)
    };
    let (from_pool, (lookup_client, from_link)) = join(ask_pool, ask_link).await;

    let newest = newest_revision(stream::select(from_pool, from_link), node, order_id).await;

    if let Some(client) = lookup_client {
        client.shutdown().await;
    }
    newest
}

/// The newest revision of `order_id` by `node` among `answers`: the first
/// one, then whatever newer arrives within [`ANSWER_GRACE`] of it or before
/// `answers` ends.
async fn newest_revision(
    answers: impl Stream<Item = Event> + Unpin,
    node: &PublicKey,
    order_id: &str,
) -> Option<Event> {
    let revisions =
        answers.filter(|event| std::future::ready(is_revision_of(event, node, order_id)));
    newest_answer(Box::pin(revisions), ANSWER_GRACE, replaceable_rank).await
}

/// Whether `event` is a revision of `order_id` as `node` publishes it.
fn is_revision_of(event: &Event, node: &PublicKey, order_id: &str) -> bool {
    event.pubkey == *node
        && event.kind.as_u16() == KIND_ORDER
        && event.tags.identifier().as_deref() == Some(order_id)
}

/// What `client`'s readable relays answer for `filter` by `deadline`, each
/// asked on its own ([`answers_from_relay`]). Empty when it has none.
pub(crate) async fn answers_from(
    client: &Client,
    filter: &Filter,
    deadline: Instant,
) -> stream::BoxStream<'static, Event> {
    let relays = client
        .relays()
        .with_capabilities(RelayCapabilities::READ)
        .await;
    stream::select_all(
        relays
            .into_values()
            .map(|relay| answers_from_relay(relay, filter.clone(), deadline)),
    )
    .boxed()
}

/// What `relay` answers for `filter` by `deadline`, errors logged and dropped.
///
/// Asked at once, and asked again, once it is back, when it dropped before
/// answering ([`dropped`]): nostr-sdk ends a lookup the instant its relay
/// drops, with no answer and no error. A link that brings the app back is
/// looked up just as `api::nostr::resync` bounces every relay the OS cut: on
/// resume, and on Android also when the link starts a new engine on a core
/// still running (`reattach_existing_pool`). Any other end is the relay's
/// answer — EOSE, `CLOSED`, the deadline, or a request it refused (never
/// connected, banned, failing) — and is final.
fn answers_from_relay(
    relay: Relay,
    filter: Filter,
    deadline: Instant,
) -> stream::BoxStream<'static, Event> {
    let asking: Option<(Asked, stream::BoxStream<'static, Event>)> = None;
    stream::unfold((relay, asking), move |(relay, mut asking)| {
        let filter = filter.clone();
        async move {
            loop {
                if let Some((asked, mut answers)) = asking.take() {
                    match answers.next().await {
                        Some(event) => return Some((event, (relay, Some((asked, answers))))),
                        None if !dropped(asked, relay.status(), relay.stats().success()) => {
                            return None
                        }
                        None => {
                            log::debug!("[order-link] {} dropped, asking again", relay.url());
                            if !connected_by(&relay, deadline).await {
                                return None;
                            }
                        }
                    }
                }
                let asked = Asked::now(&relay);
                let left = deadline.saturating_duration_since(Instant::now());
                match relay.stream_events(filter.clone()).timeout(left).await {
                    Ok(events) => {
                        let url = relay.url().clone();
                        let answers = events
                            .filter_map(move |item| {
                                let url = url.clone();
                                async move {
                                    item.inspect_err(|e| log::debug!("[order-link] {url}: {e}"))
                                        .ok()
                                }
                            })
                            .boxed();
                        asking = Some((asked, answers));
                    }
                    Err(e) => {
                        log::debug!("[order-link] {} not asked: {e}", relay.url());
                        return None;
                    }
                }
            }
        }
    })
    .boxed()
}

/// The relay's connection when a lookup was sent to it.
#[derive(Clone, Copy)]
struct Asked {
    connected: bool,
    connections: usize,
}

impl Asked {
    fn now(relay: &Relay) -> Self {
        Self {
            connected: relay.status() == RelayStatus::Connected,
            connections: relay.stats().success(),
        }
    }
}

/// Whether a relay's lookup, sent while it was `asked` and ended while it is
/// `status` with `connections` behind it, was cut by a drop rather than
/// answered: the app bounced the relay (`Terminated` — the resume pass or the
/// liveness probe, which reconnect it at once), or the connection that carried
/// the request is gone — the one it had when asked, or one that came up after
/// it (a cold relay sends a request queued before it connected) — even if it
/// is back already. A relay that was not up when asked and never came up is
/// not waited for: the pool's lookup never waited for one either.
fn dropped(asked: Asked, status: RelayStatus, connections: usize) -> bool {
    let came_up_since = connections != asked.connections;
    status == RelayStatus::Terminated
        || (status != RelayStatus::Connected && (asked.connected || came_up_since))
        || (asked.connected && came_up_since)
}

/// Whether `relay` is connected by `deadline`, waiting for it if need be. One
/// removed from the pool or banned never comes back.
async fn connected_by(relay: &Relay, deadline: Instant) -> bool {
    loop {
        match relay.status() {
            RelayStatus::Connected => return true,
            RelayStatus::Shutdown | RelayStatus::Banned => return false,
            _ if Instant::now() >= deadline => return false,
            _ => sleep(RECONNECT_POLL).await,
        }
    }
}

/// A client on `relays` alone, connecting in the background — a request sent
/// before a relay is up waits for it. `None` when there is nothing to ask.
pub(crate) async fn lookup_client(relays: &[String]) -> Option<Client> {
    let client = Client::new();
    let mut added = 0;
    for relay in relays {
        match client.add_relay(relay.as_str()).await {
            Ok(_) => added += 1,
            Err(e) => log::debug!("[order-link] relay {relay} skipped: {e}"),
        }
    }
    if added == 0 {
        return None;
    }
    client.connect().await;
    Some(client)
}

#[cfg(test)]
mod tests {
    use super::*;

    const ORDER_ID: &str = "e215c07e-b1f9-45b0-9640-0295067ee99a";
    const NODE_HEX: &str = "82fa8cb978b43c79b2156585bac2c011176a21d2aead6d9f7c575c005be88390";

    fn node() -> PublicKey {
        PublicKey::from_hex(NODE_HEX).unwrap()
    }

    fn invalid(raw: &str) -> String {
        OrderLink::parse(raw).unwrap_err().to_string()
    }

    // ── Reading a link ───────────────────────────────────────────────────────

    /// The example of mostro's `docs/SOURCE_TAG_PUBKEY.md`, as the daemon
    /// writes it into the `source` tag.
    #[test]
    fn reads_the_link_a_node_publishes() {
        let link = OrderLink::parse(&format!(
            "mostro:{ORDER_ID}?relays=wss://relay.mostro.network,wss://nos.lol&mostro={NODE_HEX}"
        ))
        .unwrap();

        assert_eq!(
            link,
            OrderLink {
                order_id: ORDER_ID.to_string(),
                relays: vec![
                    "wss://relay.mostro.network".to_string(),
                    "wss://nos.lol".to_string()
                ],
                node: Some(node()),
            }
        );
    }

    /// Daemons before mostro#678 wrote no `mostro=`: the link names no node,
    /// and the caller falls back to the active one.
    #[test]
    fn a_link_from_an_older_daemon_names_no_node() {
        let link = OrderLink::parse(&format!("mostro:{ORDER_ID}?relays=wss://nos.lol")).unwrap();

        assert_eq!(link.node, None);
        assert_eq!(link.relays, vec!["wss://nos.lol"]);
    }

    #[test]
    fn a_link_without_relays_is_still_a_link() {
        let link = OrderLink::parse(&format!("mostro:{ORDER_ID}?mostro={NODE_HEX}")).unwrap();

        assert!(link.relays.is_empty());
        assert_eq!(link.node, Some(node()));
    }

    /// What a chat app or the OS may do to a link before it arrives.
    #[test]
    fn tolerates_what_a_link_goes_through_on_its_way() {
        let upper = ORDER_ID.to_uppercase();
        let encoded = "relays=wss%3A%2F%2Fnos.lol%2Cwss%3A%2F%2Frelay.mostro.network";
        for raw in [
            format!(" MOSTRO:{upper}?{encoded} "),
            format!("mostro://{ORDER_ID}?{encoded}"),
            format!("mostro:{ORDER_ID}/?{encoded}"),
        ] {
            let link = OrderLink::parse(&raw).unwrap_or_else(|e| panic!("{raw}: {e}"));
            assert_eq!(link.order_id, ORDER_ID, "{raw}");
            assert_eq!(
                link.relays,
                vec!["wss://nos.lol", "wss://relay.mostro.network"],
                "{raw}"
            );
        }
    }

    #[test]
    fn a_node_may_be_named_by_its_npub() {
        let npub = node().to_bech32().unwrap();

        let link = OrderLink::parse(&format!("mostro:{ORDER_ID}?mostro={npub}")).unwrap();

        assert_eq!(link.node, Some(node()));
    }

    #[test]
    fn keeps_websocket_relays_once_each_and_no_more_than_the_cap() {
        let many: Vec<String> = (0..MAX_LINK_RELAYS + 3)
            .map(|i| format!("wss://relay{i}.example.com"))
            .collect();
        let raw = format!(
            "mostro:{ORDER_ID}?relays=https://not.a.relay,WSS://NOS.LOL/,wss://nos.lol,{}",
            many.join(",")
        );

        let link = OrderLink::parse(&raw).unwrap();

        assert_eq!(link.relays.len(), MAX_LINK_RELAYS);
        assert_eq!(link.relays[0], "wss://nos.lol");
        assert!(!link.relays.iter().any(|r| r.starts_with("https")));
    }

    /// Looked up before the user is asked anything: a link must not turn the
    /// app into a way to reach the user's own machine or network.
    #[test]
    fn asks_only_public_relays_over_tls() {
        let raw = format!(
            "mostro:{ORDER_ID}?relays={}",
            [
                "ws://plain.example.com",
                "wss://localhost:7777",
                "wss://relay.localhost",
                "wss://printer.local",
                "wss://router",
                "wss://127.0.0.1",
                "wss://10.0.0.2",
                "wss://172.16.5.4",
                "wss://192.168.1.1:8080",
                "wss://169.254.10.10",
                "wss://100.64.0.1",
                "wss://[::1]",
                "wss://[fd00::1]",
                "wss://[fe80::1]",
                "wss://[::ffff:192.168.1.1]",
                "wss://nos.lol",
                "wss://203.0.114.7",
            ]
            .join(",")
        );

        let link = OrderLink::parse(&raw).unwrap();

        assert_eq!(link.relays, vec!["wss://nos.lol", "wss://203.0.114.7"]);
    }

    /// Codex and CodeRabbit review of #805: a name is not read as text alone.
    /// `localhost` resolves to loopback without any network.
    #[tokio::test]
    async fn drops_a_relay_whose_name_resolves_to_a_private_address() {
        let kept = resolving_publicly(vec![
            "wss://localhost:7777".to_string(),
            "wss://127.0.0.1".to_string(),
            "wss://does-not-exist.invalid".to_string(),
        ])
        .await;

        assert!(kept.is_empty(), "{kept:?}");
    }

    #[test]
    fn public_addresses_are_told_from_private_ones() {
        for ip in ["8.8.8.8", "2606:4700::1111", "::ffff:8.8.8.8"] {
            assert!(is_public_ip(ip.parse().unwrap()), "{ip}");
        }
        for ip in [
            "10.1.2.3",
            "192.168.0.1",
            "127.0.0.1",
            "100.64.0.1",
            "::1",
            "fd00::1",
            "fe80::1",
            "::ffff:10.0.0.1",
        ] {
            assert!(!is_public_ip(ip.parse().unwrap()), "{ip}");
        }
    }

    #[test]
    fn refuses_what_is_not_an_order_link() {
        for raw in [
            format!("nostr:{ORDER_ID}"),
            format!("https://mostro.network/{ORDER_ID}"),
            "mostro:".to_string(),
            "mostro:not-an-order?relays=wss://nos.lol".to_string(),
            "not a link at all".to_string(),
        ] {
            assert!(invalid(&raw).starts_with("InvalidOrderLink"), "{raw}");
        }
    }

    /// The node decides whose orders are shown: one that cannot be read must
    /// not quietly become the active node.
    #[test]
    fn refuses_a_link_whose_node_cannot_be_read() {
        for node in ["82fa8cb9", "zz", &format!("{NODE_HEX}00")] {
            let raw = format!("mostro:{ORDER_ID}?mostro={node}");
            assert!(invalid(&raw).starts_with("InvalidOrderLink"), "{raw}");
        }
    }

    #[test]
    fn asks_only_the_link_relays_the_pool_does_not_hold() {
        let link = OrderLink::parse(&format!(
            "mostro:{ORDER_ID}?relays=wss://relay.mostro.network,wss://nos.lol,wss://extra.example.com"
        ))
        .unwrap();

        let outside = link.relays_outside(&[
            "wss://Relay.Mostro.Network/".to_string(),
            "wss://nos.lol".to_string(),
        ]);

        assert_eq!(outside, vec!["wss://extra.example.com"]);
    }

    // ── Finding the order ────────────────────────────────────────────────────

    fn order_event(keys: &Keys, order_id: &str, status: &str, revision_at: u64) -> Event {
        EventBuilder::new(Kind::from(KIND_ORDER), "")
            .tags([
                Tag::parse(["d", order_id]).unwrap(),
                Tag::parse(["k", "sell"]).unwrap(),
                Tag::parse(["s", status]).unwrap(),
                Tag::parse(["f", "USD"]).unwrap(),
                Tag::parse(["fa", "20"]).unwrap(),
                Tag::parse(["z", "order"]).unwrap(),
            ])
            .custom_created_at(Timestamp::from_secs(revision_at))
            .finalize(keys)
            .unwrap()
    }

    #[test]
    fn a_revision_is_the_nodes_order_event_for_that_id_only() {
        let node = Keys::generate();
        let id = uuid::Uuid::new_v4().to_string();

        let own = order_event(&node, &id, "pending", 1_000);
        let other_order = order_event(&node, &uuid::Uuid::new_v4().to_string(), "pending", 1_000);
        let impostor = order_event(&Keys::generate(), &id, "pending", 1_000);

        assert!(is_revision_of(&own, &node.public_key(), &id));
        assert!(!is_revision_of(&other_order, &node.public_key(), &id));
        assert!(!is_revision_of(&impostor, &node.public_key(), &id));
    }

    /// A stream that yields each event of `answers` after its delay, counted
    /// from the start, then ends.
    fn arriving(answers: Vec<(Duration, Event)>) -> impl Stream<Item = Event> + Unpin {
        Box::pin(stream::unfold(
            (answers.into_iter(), Duration::ZERO),
            |(mut rest, elapsed)| async move {
                let (at, event) = rest.next()?;
                tokio::time::sleep(at.saturating_sub(elapsed)).await;
                Some((event, (rest, at)))
            },
        ))
    }

    /// CodeRabbit review of #805: a warm pool relay answers first with an
    /// older revision, and a link relay, connected cold, brings the newer one
    /// a second later. The newer one is what the link opens.
    #[tokio::test(start_paused = true)]
    async fn a_newer_revision_from_a_slower_relay_still_wins() {
        let node = Keys::generate();
        let id = uuid::Uuid::new_v4().to_string();
        let answers = arriving(vec![
            (Duration::ZERO, order_event(&node, &id, "pending", 1_000)),
            (
                Duration::from_secs(1),
                order_event(&node, &id, "canceled", 2_000),
            ),
        ]);

        let found = newest_revision(answers, &node.public_key(), &id).await;

        assert_eq!(
            found.map(|e| e.created_at),
            Some(Timestamp::from_secs(2_000))
        );
    }

    /// Only a relay that keeps silent past the grace costs it: once every
    /// relay has answered, the lookup returns.
    #[tokio::test(start_paused = true)]
    async fn returns_once_every_relay_has_answered() {
        let node = Keys::generate();
        let id = uuid::Uuid::new_v4().to_string();
        let started = tokio::time::Instant::now();

        let found = newest_revision(
            arriving(vec![(
                Duration::ZERO,
                order_event(&node, &id, "pending", 1_000),
            )]),
            &node.public_key(),
            &id,
        )
        .await;

        assert!(found.is_some());
        assert!(started.elapsed() < ANSWER_GRACE);
    }

    /// A relay holding the events, and its URL.
    async fn relay_with(events: &[Event]) -> (nostr_sdk::local_relay::MockRelay, String) {
        use nostr_sdk::local_relay::MockRelay;

        let relay = MockRelay::run().await.expect("mock relay");
        let url = relay.url().await.to_string();
        let publisher = Client::new();
        publisher.add_relay(&url).await.expect("add relay");
        publisher
            .try_connect_relay(&url, std::time::Duration::from_secs(3))
            .await
            .expect("connect");
        for event in events {
            publisher.send_event(event).await.expect("publish");
        }
        publisher.shutdown().await;
        (relay, url)
    }

    /// The common case for a link to another node: the order lives on relays
    /// the pool has never heard of.
    #[tokio::test]
    async fn finds_the_order_on_the_relays_the_link_names() {
        let node = Keys::generate();
        let id = uuid::Uuid::new_v4().to_string();
        let (_relay, url) = relay_with(&[order_event(&node, &id, "pending", 1_000)]).await;

        let found = find_order_event(None, &[url], &node.public_key(), &id).await;

        assert_eq!(found.map(|e| e.tags.identifier()), Some(Some(id)));
    }

    #[tokio::test]
    async fn finds_the_order_through_the_pool() {
        let node = Keys::generate();
        let id = uuid::Uuid::new_v4().to_string();
        let (_relay, url) = relay_with(&[order_event(&node, &id, "pending", 1_000)]).await;
        let pool = Client::new();
        pool.add_relay(&url).await.unwrap();
        pool.connect().await;

        let found = find_order_event(Some(&pool), &[], &node.public_key(), &id).await;

        assert!(found.is_some());
    }

    /// A pool whose relays are connected, so that `relay_probe` can bounce
    /// them as the resume does.
    async fn pool_on(url: &str) -> Client {
        let pool = Client::new();
        pool.add_relay(url).await.unwrap();
        pool.try_connect_relay(url, std::time::Duration::from_secs(3))
            .await
            .unwrap();
        pool
    }

    /// A link opened from the background: the OS cut the pool's sockets while
    /// the app was away, and the resume pass (`resync`) bounces each relay
    /// while the lookup's request is on its way. nostr-sdk ends a lookup the
    /// instant its relay drops, with no answer and no error, so the order read
    /// as not found until the user retried.
    ///
    /// Single-threaded on purpose: the bounce then lands before the relay's
    /// socket task sends the request, so the relay drops before answering
    /// every time.
    #[tokio::test(flavor = "current_thread")]
    async fn a_pool_relay_that_drops_before_answering_is_asked_again() {
        let node = Keys::generate();
        let id = uuid::Uuid::new_v4().to_string();
        let (_relay, url) = relay_with(&[order_event(&node, &id, "pending", 1_000)]).await;
        let pool = pool_on(&url).await;
        let node = node.public_key();

        let (found, ()) = tokio::join!(
            find_order_event(Some(&pool), &[], &node, &id),
            crate::nostr::relay_probe::force_reconnect(&pool, &url),
        );

        assert!(found.is_some());
    }

    /// The retry is for a relay that dropped, not one that answered: a
    /// connected pool that does not hold the order says so at once.
    #[tokio::test]
    async fn a_connected_pool_without_the_order_answers_at_once() {
        let (_relay, url) = relay_with(&[]).await;
        let pool = pool_on(&url).await;
        let started = std::time::Instant::now();

        let found = find_order_event(Some(&pool), &[], &node(), ORDER_ID).await;

        assert!(found.is_none());
        assert!(started.elapsed() < ANSWER_GRACE, "{:?}", started.elapsed());
    }

    /// Only a relay that dropped is waited for. One that never came up fails
    /// the ask at once, as it did when the pool was asked as a whole, so it
    /// does not hold a missing order's answer to the deadline.
    #[tokio::test]
    async fn a_pool_relay_that_never_came_up_is_not_waited_for() {
        let (_relay, url) = relay_with(&[]).await;
        let pool = Client::new();
        pool.add_relay(&url).await.unwrap();
        let started = std::time::Instant::now();

        let found = find_order_event(Some(&pool), &[], &node(), ORDER_ID).await;

        assert!(found.is_none());
        assert!(started.elapsed() < ANSWER_GRACE, "{:?}", started.elapsed());
    }

    /// When a relay's lookup ends, whether it was cut by a drop (asked again)
    /// or answered (final): `(when asked, status now, connections now)`.
    #[test]
    fn a_lookup_is_cut_by_a_drop_and_ended_by_anything_else() {
        use RelayStatus::{Connected, Connecting, Disconnected, Terminated};
        let warm = Asked {
            connected: true,
            connections: 1,
        };
        let cold = Asked {
            connected: false,
            connections: 0,
        };
        let cases = [
            ("warm, answered", warm, Connected, 1, false),
            ("warm, lost its connection", warm, Disconnected, 1, true),
            ("warm, lost it and is back already", warm, Connected, 2, true),
            ("bounced by the app", cold, Terminated, 0, true),
            ("cold, came up and answered", cold, Connected, 1, false),
            // The request went out over the connection that came up, and it
            // dropped before the relay answered (Codex review on #820).
            ("cold, came up and dropped", cold, Disconnected, 1, true),
            ("cold, came up and is reconnecting", cold, Connecting, 1, true),
            ("cold, never came up", cold, Disconnected, 0, false),
        ];
        for (case, asked, status, connections, cut) in cases {
            assert_eq!(dropped(asked, status, connections), cut, "{case}");
        }
    }

    /// A link shared while the order was pending may be opened after it was
    /// taken: what is shown is the order now.
    #[tokio::test]
    async fn the_newest_revision_wins() {
        let node = Keys::generate();
        let id = uuid::Uuid::new_v4().to_string();
        let (_old, old_url) = relay_with(&[order_event(&node, &id, "pending", 1_000)]).await;
        let (_new, new_url) = relay_with(&[order_event(&node, &id, "canceled", 2_000)]).await;

        let found = find_order_event(None, &[old_url, new_url], &node.public_key(), &id)
            .await
            .expect("found");

        assert_eq!(found.created_at, Timestamp::from_secs(2_000));
    }

    /// Anyone can publish a Kind 38383 with any `d` tag: only the node named
    /// by the link speaks for its orders.
    #[tokio::test]
    async fn another_authors_event_for_the_same_order_is_not_the_order() {
        let node = Keys::generate();
        let id = uuid::Uuid::new_v4().to_string();
        let (_relay, url) =
            relay_with(&[order_event(&Keys::generate(), &id, "pending", 1_000)]).await;

        let found = find_order_event(None, &[url], &node.public_key(), &id).await;

        assert!(found.is_none());
    }

    #[tokio::test]
    async fn nothing_to_ask_finds_nothing() {
        let found = find_order_event(None, &[], &node(), ORDER_ID).await;

        assert!(found.is_none());
    }
}
