//! Default configuration constants for the Mostro network.
//!
//! These are compiled into the app and used on first launch when no
//! user-configured relays or Mostro node exist in the database.

use std::sync::RwLock;

/// Default relay URLs seeded on first launch.
///
/// These are the three relays the default Mostro node lists in its kind
/// 10002 relay list (and in the `source` tag of its Kind 38383 events).
/// Public relays rate-limit and cap replays differently (`relay.mostro.network`
/// stops at 300 events per REQ), so covering the node's whole set keeps the
/// book reachable when one of them is throttling us. `nos.lol` was dropped
/// when the node stopped publishing there: a relay the node does not write
/// to only ever serves stale events, and it caps concurrent REQs per
/// connection (#523).
pub const DEFAULT_RELAYS: &[&str] = &[
    "wss://relay.mostro.network",
    "wss://mostro-p2p.tech",
    "wss://relay.shadowbip.com",
];

/// Default Mostro daemon public key (hex, 32 bytes).
pub const DEFAULT_MOSTRO_PUBKEY: &str =
    "82fa8cb978b43c79b2156585bac2c011176a21d2aead6d9f7c575c005be88390";

/// Default Mostro daemon display name.
pub const DEFAULT_MOSTRO_NAME: &str = "Mostro";

// ── Trusted node registry ────────────────────────────────────────────────────

/// The service a community's support link points to.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum SupportChannel {
    Telegram,
    X,
    Instagram,
    TikTok,
    Discord,
    SimpleX,
}

/// One support link of a trusted community, copied from mostro.community.
pub struct SupportLink {
    pub channel: SupportChannel,
    /// `https://` URL.
    pub url: &'static str,
}

const fn link(channel: SupportChannel, url: &'static str) -> SupportLink {
    SupportLink { channel, url }
}

/// Mostro's own support channels, shown whatever node is active. They give
/// general support and support for the default node, which is why that node
/// lists none of its own.
pub const GENERAL_SUPPORT_LINKS: &[SupportLink] = &[
    link(SupportChannel::Telegram, "https://t.me/MostroP2P"),
    link(SupportChannel::X, "https://x.com/MostroP2P"),
];

/// Static configuration for a trusted Mostro community node.
///
/// The identity (pubkey), region label and support channels are compiled in;
/// display metadata (name, picture, about) comes from the node's Nostr kind 0
/// event — see `crate::api::nodes`.
pub struct TrustedNodeConfig {
    /// Node pubkey, 64-char lowercase hex.
    pub pubkey: &'static str,
    /// Region label: flag emoji + place name (a proper noun, not translated).
    pub region: &'static str,
    /// Where the community gives support (`social` on mostro.community).
    /// Never taken from the node's kind 0 profile, which anyone can copy.
    pub support_links: &'static [SupportLink],
    /// The community's website as mostro.community lists it — not the
    /// kind 0 `website` the node declares about itself.
    pub support_website: Option<&'static str>,
}

/// Trusted Mostro communities mirrored from mostro.community.
///
/// **Keep in sync** with `MostroP2P/community` → `src/config/communities.ts`
/// (last copied at `99a9356`) when the community list changes upstream. Its
/// `email` links are left out: the app shows none.
pub const TRUSTED_MOSTRO_NODES: &[TrustedNodeConfig] = &[
    TrustedNodeConfig {
        pubkey: "00000235a3e904cfe1213a8a54d6f1ec1bef7cc6bfaabd6193e82931ccf1366a",
        region: "🇨🇺 Cuba",
        support_links: &[
            link(SupportChannel::Telegram, "https://t.me/Cuba_Bitcoin"),
            // Not on mostro.community yet: added here first.
            link(SupportChannel::X, "https://x.com/Cuba_BTC"),
        ],
        support_website: Some("https://cubabitcoin.org/kmbalache/"),
    },
    TrustedNodeConfig {
        pubkey: "0000cc02101ec29eea9ce623258752b9d7da66c27845ed26846dd0b0fc736b40",
        region: "🇪🇸 España",
        support_links: &[link(SupportChannel::Telegram, "https://t.me/nostromostro")],
        support_website: None,
    },
    TrustedNodeConfig {
        pubkey: "00000978acc594c506976c655b6decbf2d4af25ffdaa6680f2a9568b0a88441b",
        region: "🇨🇴 Colombia",
        support_links: &[
            link(SupportChannel::Telegram, "https://t.me/ColombiaP2P"),
            link(SupportChannel::X, "https://x.com/ColombiaP2P"),
        ],
        support_website: None,
    },
    TrustedNodeConfig {
        pubkey: "00007cb3305fb972f5cc83f83a8fbca1e64e93c9d1369880a9fd62ef95d23f91",
        region: "🇧🇴 Bolivia",
        support_links: &[
            link(SupportChannel::Telegram, "https://t.me/btcxbolivia"),
            link(SupportChannel::X, "https://x.com/btcxbolivia"),
            link(
                SupportChannel::Instagram,
                "https://www.instagram.com/btcxbolivia",
            ),
            link(
                SupportChannel::TikTok,
                "https://www.tiktok.com/@btcxbolivia",
            ),
        ],
        support_website: None,
    },
    TrustedNodeConfig {
        pubkey: "000009ee1e4b1dc7add19ab30e4ef854d7b562e208b62686fd9002b50b24dabb",
        region: "🇻🇪 Venezuela",
        support_links: &[link(SupportChannel::Telegram, "https://t.me/MostroVzla")],
        support_website: None,
    },
    TrustedNodeConfig {
        pubkey: "b3626fe91b602bdbca3673bec0855221f41dc8f6d0e4027e51eaa525d68d87f2",
        region: "🇦🇷 Argentina",
        support_links: &[
            link(SupportChannel::Telegram, "https://t.me/lacryptaok"),
            link(SupportChannel::X, "https://x.com/LaCryptaOk"),
            link(SupportChannel::Discord, "https://discord.lacrypta.ar"),
        ],
        support_website: Some("https://lacrypta.ar/"),
    },
    TrustedNodeConfig {
        pubkey: "00037abd44e7a846689e230d5446abcd0d56a344fa81fff85c09d1929feda486",
        region: "🇧🇷 Brasil",
        support_links: &[link(
            SupportChannel::Telegram,
            "https://t.me/+GyVD_uH9-Gw0OGRh",
        )],
        support_website: None,
    },
    TrustedNodeConfig {
        pubkey: "da23a31d75572138ab8149911a04224812a34bda679caba7cb1824fdf7c592ec",
        region: "🇪🇺 Europa",
        support_links: &[
            link(
                SupportChannel::Telegram,
                "https://t.me/MostroEuropaCommunity",
            ),
            link(
                SupportChannel::SimpleX,
                "https://smp4.simplex.im/g#iK1XkR7PQtCnzgB8qD0x0n00wxMbXP6qD7854xp6EXE",
            ),
        ],
        support_website: Some("https://mostroeuropa.github.io/"),
    },
    TrustedNodeConfig {
        pubkey: "001bd4747d7d265edfe3bd3b7299886146ad850d51095fe77b763c32015685b9",
        region: "🇪🇨 Ecuador",
        support_links: &[link(SupportChannel::Telegram, "https://t.me/P2PBitcoinEC")],
        support_website: Some("https://mostro.bitmaxis.com/"),
    },
    TrustedNodeConfig {
        pubkey: "00003f6be51b51a1a0cf9c94232ab1bba1f5c1bfd5a0e8687e9647558536b791",
        region: "🇲🇽 México",
        support_links: &[link(SupportChannel::Telegram, "https://t.me/MostroMexico")],
        support_website: None,
    },
    TrustedNodeConfig {
        pubkey: "5ec475cf67a53e2f4fb67731777ef99e69ee891b3a970dab2171d7a0903420b2",
        region: "🇵🇾 Paraguay",
        support_links: &[
            link(SupportChannel::X, "https://x.com/BTCParaguay"),
            link(
                SupportChannel::Instagram,
                "https://www.instagram.com/bitcoinparaguay/",
            ),
        ],
        support_website: Some("https://bitcoinparaguay.org"),
    },
    // Not on mostro.community: its support is `GENERAL_SUPPORT_LINKS`.
    TrustedNodeConfig {
        pubkey: DEFAULT_MOSTRO_PUBKEY,
        region: "🌐",
        support_links: &[],
        support_website: None,
    },
];

/// The push server (docs/PUSH_NOTIFICATIONS.md §3). The Fly.io instance the
/// server repository deploys; a build may point elsewhere with
/// `PUSH_SERVER_URL` at compile time (forks, a local server under test).
pub const DEFAULT_PUSH_SERVER_URL: &str = "https://mostro-push-server.fly.dev";

static PUSH_SERVER_URL_OVERRIDE: RwLock<Option<String>> = RwLock::new(None);

/// The push server base URL: the runtime override (tests), else the
/// compile-time `PUSH_SERVER_URL`, else the default. No trailing slash.
pub fn push_server_url() -> String {
    if let Some(url) = PUSH_SERVER_URL_OVERRIDE.read().unwrap().clone() {
        return url;
    }
    option_env!("PUSH_SERVER_URL")
        .unwrap_or(DEFAULT_PUSH_SERVER_URL)
        .trim_end_matches('/')
        .to_string()
}

/// Set (or clear) the push server URL override.
pub fn set_push_server_url_override(url: Option<String>) {
    *PUSH_SERVER_URL_OVERRIDE.write().unwrap() = url.map(|u| u.trim_end_matches('/').to_string());
}

// ── Runtime pubkey override ──────────────────────────────────────────────────

static ACTIVE_MOSTRO_PUBKEY: RwLock<Option<String>> = RwLock::new(None);

/// Returns the active Mostro pubkey — either the user-selected override or
/// the compiled-in default.
pub fn active_mostro_pubkey() -> String {
    ACTIVE_MOSTRO_PUBKEY
        .read()
        .unwrap()
        .clone()
        .unwrap_or_else(|| DEFAULT_MOSTRO_PUBKEY.to_string())
}

static ORDER_EXPIRY_OVERRIDE: RwLock<Option<u64>> = RwLock::new(None);

/// Seconds after creation a new order asks the daemon to expire it, when
/// the Mortsom test environment set one. `None` leaves the expiry to the
/// daemon's own default, as every production build does.
pub fn order_expiry_override() -> Option<u64> {
    *ORDER_EXPIRY_OVERRIDE.read().unwrap()
}

/// Set (or clear) the order expiry the test environment asks for.
pub fn set_order_expiry_override(secs: Option<u64>) {
    *ORDER_EXPIRY_OVERRIDE.write().unwrap() = secs;
}

/// Set (or clear) the active Mostro pubkey override.
///
/// Any daemon responses still in flight from a previously active
/// daemon will be rejected by `dispatch_mostro_message` once this changes
/// — callers that care about clean handoff should quiesce pending trades
/// before swapping the override.
pub fn set_active_mostro_pubkey(pubkey: Option<String>) {
    *ACTIVE_MOSTRO_PUBKEY.write().unwrap() = pubkey;
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The hosts a link to `channel` may be on.
    fn hosts_of(channel: SupportChannel) -> &'static [&'static str] {
        match channel {
            SupportChannel::Telegram => &["t.me"],
            SupportChannel::X => &["x.com"],
            SupportChannel::Instagram => &["www.instagram.com", "instagram.com"],
            SupportChannel::TikTok => &["www.tiktok.com", "tiktok.com"],
            SupportChannel::Discord => &["discord.gg", "discord.com", "discord.lacrypta.ar"],
            SupportChannel::SimpleX => &["smp4.simplex.im"],
        }
    }

    fn host(url: &str) -> &str {
        let rest = url
            .strip_prefix("https://")
            .unwrap_or_else(|| panic!("not https: {url}"));
        rest.split('/').next().unwrap()
    }

    /// Every community mostro.community lists gives support somewhere; only
    /// the default node, which is not on it, has no channel of its own: its
    /// support is Mostro's general channels.
    #[test]
    fn every_community_but_the_default_node_has_a_support_channel() {
        for n in TRUSTED_MOSTRO_NODES {
            let has_one = !n.support_links.is_empty() || n.support_website.is_some();
            if n.pubkey == DEFAULT_MOSTRO_PUBKEY {
                assert!(
                    !has_one,
                    "the default node's support is the general channels"
                );
            } else {
                assert!(has_one, "{} has no support channel", n.region);
            }
        }
    }

    /// A support link opens a site: `https://` only, on the service it is
    /// shown as, so a Telegram row never leads elsewhere.
    #[test]
    fn every_support_link_is_https_on_its_own_service() {
        for n in TRUSTED_MOSTRO_NODES {
            for l in n.support_links {
                assert!(
                    hosts_of(l.channel).contains(&host(l.url)),
                    "{}: {:?} link on {}",
                    n.region,
                    l.channel,
                    l.url
                );
            }
            if let Some(site) = n.support_website {
                host(site);
            }
        }
        for l in GENERAL_SUPPORT_LINKS {
            assert!(
                hosts_of(l.channel).contains(&host(l.url)),
                "general: {:?} link on {}",
                l.channel,
                l.url
            );
        }
    }

    /// The seeded relays are exactly the ones the default node announces in
    /// its kind 10002 list, in its order. A relay the node dropped must go
    /// too: the node no longer publishes there, so the client would only
    /// read stale events from it.
    #[test]
    fn default_relays_are_the_default_node_relay_list() {
        assert_eq!(
            DEFAULT_RELAYS,
            &[
                "wss://relay.mostro.network",
                "wss://mostro-p2p.tech",
                "wss://relay.shadowbip.com",
            ]
        );
    }
}
