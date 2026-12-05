//! The release a newer build of this app was published as
//! (`specs/007-update-notice/spec.md`).
//!
//! Every release, the `zapstore` job of `.github/workflows/release.yml` signs
//! a kind `30063` event with the project's Zapstore key, once the GitHub
//! release is out:
//!
//! ```text
//! ["i", "foundation.mostro.app"]
//! ["version", "2.1.3"]
//! ["d", "foundation.mostro.app@2.1.3"]
//! ```
//!
//! The same key lists other apps of the project, so the author alone does not
//! say whose release it is: the `i` tag does. Only the version is taken from
//! an event — never its text, never a URL. Every link the app offers is built
//! from that version by the app itself.

use futures_util::future::join;
use futures_util::{stream, StreamExt};
use nostr_sdk::prelude::*;
use semver::Version;

use crate::nostr::first_answer::newest_answer;
use crate::nostr::order_link::{answers_from, lookup_client};
use crate::rt::time::{Duration, Instant};

/// A software release (Zapstore's release event).
pub const KIND_RELEASE: u16 = 30063;

/// The key the release workflow signs with, as `zapstore.yaml` names it
/// (`pubkey`). `the_publisher_is_the_one_the_release_signs_with` holds the two
/// equal.
pub const PUBLISHER: &str = "npub1m0str0kss9282qw6mlslgrdgagw8n63qy9qagtv26ar0p7k282dqx30dna";

/// This app among the publisher's: the Android application id, which is what
/// the release event's `i` tag carries.
pub const APP_ID: &str = "foundation.mostro.app";

/// The relay `zsp publish` writes to. Asked through a client of its own that
/// lives for one lookup: it never joins the pool, is never persisted and gets
/// none of the long-lived subscriptions.
pub const ZAPSTORE_RELAY: &str = "wss://relay.zapstore.dev";

/// How long the relays get to answer, the budget of the other one-shot reads.
const LOOKUP_TIMEOUT: Duration = Duration::from_secs(10);

/// How long the lookup keeps listening after the first release, for the relay
/// that holds a newer one and answers later: the Zapstore relay is connected
/// cold, after the pool's warm ones.
const ANSWER_GRACE: Duration = Duration::from_secs(3);

/// Releases asked of each relay. They come newest first; a patch to an older
/// line published after the latest release must not push that one out.
const RELEASES_ASKED: usize = 10;

/// Why an event is not a release of this app.
#[derive(Debug, Clone, PartialEq, Eq, thiserror::Error)]
pub enum ReleaseError {
    #[error("kind {0} is not a release")]
    WrongKind(u16),
    #[error("the author is not the release publisher")]
    WrongAuthor,
    #[error("the signature does not match the event")]
    BadSignature,
    #[error("the release is of another app")]
    AnotherApp,
    #[error("the `version` tag is missing")]
    MissingVersion,
    #[error("`{0}` is not a release version (MAJOR.MINOR.PATCH)")]
    BadVersion(String),
    #[error("the `d` tag does not name this app at that version")]
    IdentifierMismatch,
}

/// The publisher's key. `None` only if [`PUBLISHER`] stops decoding, which a
/// test rules out; then no release is ever read.
pub fn publisher() -> Option<PublicKey> {
    PublicKey::from_bech32(PUBLISHER).ok()
}

/// The releases of this app by `publisher`.
pub fn release_filter(publisher: &PublicKey) -> Filter {
    Filter::new()
        .kind(Kind::from(KIND_RELEASE))
        .author(*publisher)
        .custom_tag(SingleLetterTag::LOWERCASE_I, APP_ID)
        .limit(RELEASES_ASKED)
}

/// The version `event` releases this app at.
///
/// Checked here whatever the relay filtered: the author, the signature, the
/// app, and a `d` tag that agrees with the `version` tag. A pre-release or a
/// version with build metadata is not a release anyone is told about.
pub fn released_version(event: &Event, publisher: &PublicKey) -> Result<Version, ReleaseError> {
    if event.kind.as_u16() != KIND_RELEASE {
        return Err(ReleaseError::WrongKind(event.kind.as_u16()));
    }
    if event.pubkey != *publisher {
        return Err(ReleaseError::WrongAuthor);
    }
    // Explicit, whatever the relay pool verifies on its own.
    if event.verify().is_err() {
        return Err(ReleaseError::BadSignature);
    }
    if tag_value(event, "i") != Some(APP_ID) {
        return Err(ReleaseError::AnotherApp);
    }
    let raw = tag_value(event, "version").ok_or(ReleaseError::MissingVersion)?;
    let version = parse_release_version(raw)?;
    if tag_value(event, "d") != Some(format!("{APP_ID}@{raw}").as_str()) {
        return Err(ReleaseError::IdentifierMismatch);
    }
    Ok(version)
}

/// `MAJOR.MINOR.PATCH` and nothing else: the form a release tag takes, and
/// the only one safe to put in a link.
fn parse_release_version(raw: &str) -> Result<Version, ReleaseError> {
    let bad = || ReleaseError::BadVersion(raw.to_string());
    let version = Version::parse(raw).map_err(|_| bad())?;
    if !version.pre.is_empty() || !version.build.is_empty() {
        return Err(bad());
    }
    Ok(version)
}

/// The first value of the first `name` tag.
fn tag_value<'a>(event: &'a Event, name: &str) -> Option<&'a str> {
    event.tags.iter().find_map(|tag| match tag.as_slice() {
        [key, value, ..] if key == name => Some(value.as_str()),
        _ => None,
    })
}

/// The highest version this app was released at, asked of `pool`'s relays and
/// of [`ZAPSTORE_RELAY`] at once. `None` when no relay holds a release, or
/// none answered in time.
pub async fn find_latest_release(pool: Option<&Client>) -> Option<Version> {
    let publisher = publisher()?;
    let filter = release_filter(&publisher);
    let deadline = Instant::now() + LOOKUP_TIMEOUT;

    let ask_pool = async {
        match pool {
            Some(client) => answers_from(client, &filter, deadline).await,
            None => stream::empty().boxed(),
        }
    };
    let ask_zapstore = async {
        let client = lookup_client(&[ZAPSTORE_RELAY.to_string()]).await;
        let events = match &client {
            Some(client) => answers_from(client, &filter, deadline).await,
            None => stream::empty().boxed(),
        };
        (client, events)
    };
    let (from_pool, (zapstore, from_zapstore)) = join(ask_pool, ask_zapstore).await;

    let latest = highest_release(stream::select(from_pool, from_zapstore), &publisher).await;

    if let Some(client) = zapstore {
        client.shutdown().await;
    }
    latest
}

/// The highest version among the releases in `answers`: the first one, then
/// whatever higher arrives within [`ANSWER_GRACE`] of it or before `answers`
/// ends. By version, not by date: a patch to an older line is published later
/// and is not the newest release.
async fn highest_release(
    answers: impl futures_util::Stream<Item = Event> + Unpin,
    publisher: &PublicKey,
) -> Option<Version> {
    let versions = answers.filter_map(|event| {
        let version = released_version(&event, publisher);
        if let Err(reason) = &version {
            log::debug!("[app-update] event {} dropped: {reason}", event.id);
        }
        std::future::ready(version.ok())
    });
    newest_answer(Box::pin(versions), ANSWER_GRACE, Version::clone).await
}

#[cfg(test)]
mod tests {
    use super::*;

    fn release_tags(app: &str, version: &str) -> Vec<Tag> {
        vec![
            Tag::parse(["i", app]).unwrap(),
            Tag::parse(["version", version]).unwrap(),
            Tag::parse(["d", &format!("{app}@{version}")]).unwrap(),
            Tag::parse(["f", "android-arm64-v8a"]).unwrap(),
        ]
    }

    fn release(keys: &Keys, app: &str, version: &str) -> Event {
        EventBuilder::new(Kind::from(KIND_RELEASE), "# notes")
            .tags(release_tags(app, version))
            .finalize(keys)
            .unwrap()
    }

    fn version(raw: &str) -> Version {
        Version::parse(raw).unwrap()
    }

    #[test]
    fn the_publisher_decodes() {
        // Act
        let key = publisher();

        // Assert
        assert_eq!(
            key.map(|k| k.to_hex()).as_deref(),
            Some("dbe0b1bed081547501dadfe1f40da8ea1c79ea202141d42d8ad746f0faca3a9a")
        );
    }

    #[test]
    fn the_publisher_is_the_one_the_release_signs_with() {
        // Arrange: zsp refuses any key but the one zapstore.yaml names.
        let listing = include_str!("../../../zapstore.yaml");

        // Act
        let named = listing
            .lines()
            .find_map(|line| line.strip_prefix("pubkey:"))
            .map(str::trim);

        // Assert
        assert_eq!(named, Some(PUBLISHER));
    }

    #[test]
    fn the_app_id_is_the_android_application_id() {
        // Arrange: the `i` tag of a release is the id zsp reads from the APK.
        let gradle = include_str!("../../../android/app/build.gradle.kts");

        // Act
        let declared = gradle.contains(&format!("applicationId = \"{APP_ID}\""));

        // Assert
        assert!(declared, "APP_ID must stay the Android applicationId");
    }

    #[test]
    fn a_release_of_this_app_gives_its_version() {
        // Arrange
        let keys = Keys::generate();
        let event = release(&keys, APP_ID, "2.1.3");

        // Act
        let got = released_version(&event, &keys.public_key());

        // Assert
        assert_eq!(got, Ok(version("2.1.3")));
    }

    #[test]
    fn a_release_of_another_app_by_the_same_key_is_refused() {
        // Arrange: the publisher also lists Bosstro.
        let keys = Keys::generate();
        let event = release(&keys, "foundation.mostro.bosstro", "9.0.0");

        // Act
        let got = released_version(&event, &keys.public_key());

        // Assert
        assert_eq!(got, Err(ReleaseError::AnotherApp));
    }

    #[test]
    fn a_release_by_another_key_is_refused() {
        // Arrange
        let publisher = Keys::generate().public_key();
        let event = release(&Keys::generate(), APP_ID, "9.0.0");

        // Act
        let got = released_version(&event, &publisher);

        // Assert
        assert_eq!(got, Err(ReleaseError::WrongAuthor));
    }

    #[test]
    fn another_kind_is_refused() {
        // Arrange
        let keys = Keys::generate();
        let event = EventBuilder::new(Kind::from(32267u16), "")
            .tags(release_tags(APP_ID, "9.0.0"))
            .finalize(&keys)
            .unwrap();

        // Act
        let got = released_version(&event, &keys.public_key());

        // Assert
        assert_eq!(got, Err(ReleaseError::WrongKind(32267)));
    }

    #[test]
    fn a_d_tag_that_names_another_version_is_refused() {
        // Arrange
        let keys = Keys::generate();
        let event = EventBuilder::new(Kind::from(KIND_RELEASE), "")
            .tags([
                Tag::parse(["i", APP_ID]).unwrap(),
                Tag::parse(["version", "9.0.0"]).unwrap(),
                Tag::parse(["d", &format!("{APP_ID}@2.1.3")]).unwrap(),
            ])
            .finalize(&keys)
            .unwrap();

        // Act
        let got = released_version(&event, &keys.public_key());

        // Assert
        assert_eq!(got, Err(ReleaseError::IdentifierMismatch));
    }

    #[test]
    fn a_release_without_a_version_is_refused() {
        // Arrange
        let keys = Keys::generate();
        let event = EventBuilder::new(Kind::from(KIND_RELEASE), "")
            .tags([Tag::parse(["i", APP_ID]).unwrap()])
            .finalize(&keys)
            .unwrap();

        // Act
        let got = released_version(&event, &keys.public_key());

        // Assert
        assert_eq!(got, Err(ReleaseError::MissingVersion));
    }

    #[test]
    fn only_a_plain_release_version_is_read() {
        // Arrange: a pre-release, build metadata, a short form, and text that
        // would change the link it is put in.
        let keys = Keys::generate();

        for raw in ["2.2.0-beta.1", "2.2.0+7", "2.2", "v2.2.0", "2.2.0/../x", ""] {
            let event = release(&keys, APP_ID, raw);

            // Act
            let got = released_version(&event, &keys.public_key());

            // Assert
            assert_eq!(got, Err(ReleaseError::BadVersion(raw.to_string())), "{raw}");
        }
    }

    #[test]
    fn a_tampered_release_is_refused() {
        // Arrange: a valid release whose version tag was changed afterwards.
        let keys = Keys::generate();
        let signed = release(&keys, APP_ID, "2.1.3");
        let mut json: serde_json::Value = serde_json::from_str(&signed.as_json()).unwrap();
        json["tags"] = serde_json::json!([
            ["i", APP_ID],
            ["version", "9.0.0"],
            ["d", format!("{APP_ID}@9.0.0")]
        ]);
        let tampered = Event::from_json(json.to_string()).unwrap();

        // Act
        let got = released_version(&tampered, &keys.public_key());

        // Assert
        assert_eq!(got, Err(ReleaseError::BadSignature));
    }

    #[test]
    fn the_filter_asks_for_this_app_only() {
        // Arrange
        let keys = Keys::generate();

        // Act
        let filter = release_filter(&keys.public_key());

        // Assert
        assert!(filter.match_event(&release(&keys, APP_ID, "2.1.3"), MatchEventOptions::new()));
        assert!(!filter.match_event(
            &release(&keys, "foundation.mostro.bosstro", "2.1.3"),
            MatchEventOptions::new()
        ));
    }

    #[tokio::test(start_paused = true)]
    async fn the_highest_version_wins_not_the_last_published() {
        // Arrange: 2.1.4 patches an older line after 2.2.0 came out, and a
        // release of another app sits among them.
        let keys = Keys::generate();
        let answers = stream::iter(vec![
            release(&keys, APP_ID, "2.2.0"),
            release(&keys, "foundation.mostro.bosstro", "9.0.0"),
            release(&keys, APP_ID, "2.1.4"),
        ]);

        // Act
        let got = highest_release(answers, &keys.public_key()).await;

        // Assert
        assert_eq!(got, Some(version("2.2.0")));
    }

    #[tokio::test(start_paused = true)]
    async fn no_release_of_this_app_gives_nothing() {
        // Arrange
        let keys = Keys::generate();
        let answers = stream::iter(vec![release(&keys, "foundation.mostro.bosstro", "9.0.0")]);

        // Act
        let got = highest_release(answers, &keys.public_key()).await;

        // Assert
        assert_eq!(got, None);
    }
}
