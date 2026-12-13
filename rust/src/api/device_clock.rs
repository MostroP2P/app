//! Whether the device clock is right (`specs/008-device-clock/spec.md`).
//!
//! The app dates its events with the device clock, and the daemon drops an
//! event dated too far from its own without answering. The reference is the
//! `Date` header the user's own relays put on an HTTPS answer: nobody is
//! asked that the app does not already talk to.

use anyhow::Result;

/// What a check of the device clock found.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum DeviceClock {
    /// Close enough to the reference to trade.
    InSync,
    /// Off by this many seconds: positive when the device runs ahead.
    Off { offset_secs: i32 },
    /// No reference could be read, so nothing is known about the clock.
    Unverified,
    /// This platform cannot read the reference at all: a browser does not
    /// let a page see another origin's `Date`.
    Unsupported,
}

/// Compare the device clock with the user's relays. One failed pass is
/// repeated: at launch and on resume the network may not be back yet.
pub async fn check_device_clock() -> Result<DeviceClock> {
    #[cfg(target_arch = "wasm32")]
    return Ok(DeviceClock::Unsupported);

    #[cfg(not(target_arch = "wasm32"))]
    Ok(native::check().await)
}

#[cfg(not(target_arch = "wasm32"))]
mod native {
    use futures_util::future::join_all;

    use super::DeviceClock;
    use crate::api::logging::{blog_info, blog_warn, display_relay};
    use crate::api::types::{RelayInfo, RelayStatus};
    use crate::rt::time::{sleep, Duration, Instant, SystemTime, UNIX_EPOCH};

    /// An offset beyond this is reported. The daemon drops events more than
    /// 10 s old, so half of that leaves room for the clock to drift and for
    /// the event to travel.
    const MAX_OFFSET_MS: i64 = 5_000;

    /// A relay answers within this or is not a reading: half of the round
    /// trip is the error the reading may carry.
    const MAX_ROUND_TRIP: Duration = Duration::from_secs(4);

    /// Readings this far from the median or less agree with it.
    const AGREEMENT_MS: i64 = 3_000;

    /// Relays asked in one pass.
    const MAX_RELAYS: usize = 3;

    const RETRY_DELAY: Duration = Duration::from_secs(3);

    /// How far the clock may part from the time elapsed during a pass before
    /// it counts as set meanwhile.
    const MAX_STEP: Duration = Duration::from_secs(1);

    pub(super) async fn check() -> DeviceClock {
        let found = match measure().await {
            Some(offset) => Some(offset),
            None => {
                sleep(RETRY_DELAY).await;
                measure().await
            }
        };
        match found {
            Some(offset_ms) => {
                let line = format!("device clock offset {offset_ms} ms");
                let verdict = verdict(offset_ms);
                if verdict == DeviceClock::InSync {
                    blog_info("clock", line);
                } else {
                    blog_warn("clock", line);
                }
                verdict
            }
            None => {
                blog_warn("clock", "device clock not checked: no reference".into());
                DeviceClock::Unverified
            }
        }
    }

    pub(super) fn verdict(offset_ms: i64) -> DeviceClock {
        if offset_ms.abs() <= MAX_OFFSET_MS {
            return DeviceClock::InSync;
        }
        DeviceClock::Off {
            offset_secs: (offset_ms as f64 / 1000.0).round() as i32,
        }
    }

    /// One pass over the relays, in milliseconds. A pass during which the
    /// clock was set gives nothing: its readings are of the clock before.
    async fn measure() -> Option<i64> {
        let relays = crate::api::nostr::get_relays().await.unwrap_or_default();
        let clock_before = wall_clock()?;
        let started = Instant::now();
        let readings = join_all(reference_urls(&relays).into_iter().map(read_offset)).await;
        if clock_stepped(clock_before, wall_clock()?, started.elapsed()) {
            blog_info("clock", "device clock set during the check".into());
            return None;
        }
        agreed_offset(readings.into_iter().flatten().collect())
    }

    fn wall_clock() -> Option<Duration> {
        SystemTime::now().duration_since(UNIX_EPOCH).ok()
    }

    pub(super) fn clock_stepped(before: Duration, after: Duration, elapsed: Duration) -> bool {
        after.abs_diff(before + elapsed) > MAX_STEP
    }

    /// The HTTPS address of the relays to ask, connected ones first. An
    /// onion address needs Tor, and a `ws://` one has no certificate behind
    /// its answer. Relays that share an address are one reference, not two votes.
    pub(super) fn reference_urls(relays: &[RelayInfo]) -> Vec<String> {
        let mut usable: Vec<&RelayInfo> = relays
            .iter()
            .filter(|r| r.is_active && !r.is_blacklisted)
            .collect();
        usable.sort_by_key(|r| !matches!(r.status, RelayStatus::Connected));
        let mut urls = Vec::new();
        for url in usable.into_iter().filter_map(|r| https_url(&r.url)) {
            if !urls.contains(&url) {
                urls.push(url);
            }
        }
        urls.truncate(MAX_RELAYS);
        urls
    }

    fn https_url(relay: &str) -> Option<String> {
        let mut url = reqwest::Url::parse(relay).ok()?;
        if url.scheme() != "wss" || url.host_str()?.ends_with(".onion") {
            return None;
        }
        url.set_scheme("https").ok()?;
        // Only the host is asked: a relay URL may carry a token in the rest.
        url.set_username("").ok()?;
        url.set_password(None).ok()?;
        url.set_path("/");
        url.set_query(None);
        url.set_fragment(None);
        Some(url.into())
    }

    /// The device clock minus the server's, or `None` when the answer is no
    /// reading. The status does not matter: a relay that refuses the method
    /// dates its refusal too.
    async fn read_offset(url: String) -> Option<i64> {
        // No redirect is followed: it could lead to a host that is not one
        // of the user's relays.
        let client = reqwest::Client::builder()
            .redirect(reqwest::redirect::Policy::none())
            .timeout(MAX_ROUND_TRIP)
            .build()
            .ok()?;
        let sent_at = wall_clock()?;
        let started = Instant::now();
        let response = match client.head(&url).send().await {
            Ok(response) => response,
            Err(e) => {
                let why = if e.is_timeout() {
                    "timeout"
                } else {
                    "transport"
                };
                blog_info(
                    "clock",
                    format!("{} gave no time: {why}", display_relay(&url)),
                );
                return None;
            }
        };
        let round_trip = started.elapsed();
        let header = |name: &str| response.headers().get(name)?.to_str().ok();
        offset_from(sent_at, round_trip, header("date")?, header("age"))
    }

    /// The offset one answer shows. The server is taken to have dated it
    /// halfway through the round trip, and halfway through the second its
    /// header names. An answer out of a cache carries the date it was stored.
    pub(super) fn offset_from(
        sent_at: Duration,
        round_trip: Duration,
        date: &str,
        age: Option<&str>,
    ) -> Option<i64> {
        if age.is_some_and(|age| age.trim() != "0") {
            return None;
        }
        let server = chrono::DateTime::parse_from_rfc2822(date).ok()?;
        let server_ms = server.timestamp().checked_mul(1000)?.checked_add(500)?;
        let device_ms = i64::try_from((sent_at + round_trip / 2).as_millis()).ok()?;
        device_ms.checked_sub(server_ms)
    }

    /// The median, when more than half of the readings agree with it. One
    /// relay with a wrong clock is outvoted; two that contradict each other
    /// settle nothing.
    pub(super) fn agreed_offset(mut readings: Vec<i64>) -> Option<i64> {
        readings.sort_unstable();
        let median = *readings.get(readings.len() / 2)?;
        let agreeing = readings
            .iter()
            .filter(|r| r.saturating_sub(median).saturating_abs() <= AGREEMENT_MS)
            .count();
        (agreeing * 2 > readings.len()).then_some(median)
    }
}

#[cfg(all(test, not(target_arch = "wasm32")))]
mod tests {
    use super::native::{agreed_offset, clock_stepped, offset_from, reference_urls, verdict};
    use super::DeviceClock;
    use crate::api::types::{RelayInfo, RelaySource, RelayStatus};
    use std::time::Duration;

    const DATE: &str = "Sat, 12 Dec 2026 18:09:56 GMT";
    const DATE_SECS: u64 = 1_797_098_996;

    fn relay(url: &str, status: RelayStatus) -> RelayInfo {
        RelayInfo {
            url: url.into(),
            is_active: true,
            is_default: false,
            source: RelaySource::UserAdded,
            is_blacklisted: false,
            status,
            last_connected_at: None,
            last_error: None,
        }
    }

    /// A device `ahead_secs` off sends at that time and waits a second.
    fn offset_of(ahead_secs: i64) -> i64 {
        let sent = Duration::from_secs(DATE_SECS.checked_add_signed(ahead_secs).unwrap());
        offset_from(sent, Duration::from_secs(1), DATE, None).unwrap()
    }

    #[test]
    fn a_right_clock_reads_no_offset() {
        assert_eq!(offset_of(0), 0);
        assert_eq!(verdict(0), DeviceClock::InSync);
    }

    #[test]
    fn an_offset_says_its_direction_and_size() {
        assert_eq!(verdict(offset_of(60)), DeviceClock::Off { offset_secs: 60 });
        assert_eq!(
            verdict(offset_of(-60)),
            DeviceClock::Off { offset_secs: -60 }
        );
    }

    #[test]
    fn five_seconds_are_tolerated_either_way_and_no_more() {
        for within in [5_000, -5_000] {
            assert_eq!(verdict(within), DeviceClock::InSync, "{within}");
        }
        for beyond in [5_001, -5_001] {
            assert_eq!(
                verdict(beyond),
                DeviceClock::Off {
                    offset_secs: 5 * beyond.signum() as i32
                },
                "{beyond}"
            );
        }
    }

    #[test]
    fn an_answer_that_dates_nothing_is_no_reading() {
        let read = |date, age| {
            offset_from(
                Duration::from_secs(DATE_SECS),
                Duration::from_secs(1),
                date,
                age,
            )
        };
        assert_eq!(read("yesterday", None), None);
        assert_eq!(read(DATE, Some("120")), None, "served from a cache");
        assert!(read(DATE, Some("0")).is_some());
    }

    #[test]
    fn one_wrong_relay_is_outvoted_and_a_tie_settles_nothing() {
        assert_eq!(agreed_offset(vec![]), None);
        assert_eq!(agreed_offset(vec![60_000]), Some(60_000));
        assert_eq!(agreed_offset(vec![200, 900_000, -300]), Some(200));
        assert_eq!(agreed_offset(vec![0, 60_000]), None);
        assert_eq!(agreed_offset(vec![0, 60_000, 120_000]), None);
    }

    #[test]
    fn only_the_host_of_the_users_secure_relays_is_asked() {
        let mut off = relay("wss://off.example", RelayStatus::Connected);
        off.is_active = false;
        let mut banned = relay("wss://banned.example", RelayStatus::Connected);
        banned.is_blacklisted = true;
        let urls = reference_urls(&[
            off,
            banned,
            relay("ws://10.0.2.2:7000", RelayStatus::Connected),
            relay("wss://abc.onion", RelayStatus::Connected),
            relay("wss://down.example", RelayStatus::Disconnected),
            relay(
                "wss://user:pw@up.example:444/v1?token=x",
                RelayStatus::Connected,
            ),
        ]);
        assert_eq!(urls, ["https://up.example:444/", "https://down.example/"]);
    }

    #[test]
    fn at_most_three_relays_are_asked() {
        let relays: Vec<_> = (0..5)
            .map(|n| relay(&format!("wss://r{n}.example"), RelayStatus::Connected))
            .collect();
        assert_eq!(reference_urls(&relays).len(), 3);
    }

    #[test]
    fn two_relays_on_one_host_are_one_reference() {
        let urls = reference_urls(&[
            relay("wss://same.example/a", RelayStatus::Connected),
            relay("wss://same.example/b", RelayStatus::Connected),
            relay("wss://good.example", RelayStatus::Connected),
            relay("wss://other.example", RelayStatus::Connected),
        ]);
        assert_eq!(
            urls,
            [
                "https://same.example/",
                "https://good.example/",
                "https://other.example/"
            ]
        );
    }

    #[test]
    fn a_clock_set_during_the_pass_is_noticed_either_way() {
        let at = Duration::from_secs;
        assert!(!clock_stepped(at(100), at(102), at(2)));
        assert!(!clock_stepped(at(100), at(103), at(2)), "within a second");
        assert!(clock_stepped(at(100), at(162), at(2)), "set forward");
        assert!(clock_stepped(at(100), at(42), at(2)), "set back");
    }
}
