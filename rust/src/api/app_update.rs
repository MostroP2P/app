//! The update notice's bridge surface (`specs/007-update-notice/spec.md`):
//! whether a newer release of this app is out, and the stream that says when
//! that changes.
//!
//! Rust decides: the release comes from `nostr::app_update`, signed and
//! checked, and is compared with the version this build carries. Dart draws
//! the notice and builds the links from what is handed over — a version and
//! the build's Android ABI, never anything a relay wrote.

use anyhow::{bail, Result};
use semver::Version;
use tokio::sync::broadcast;
use tokio::sync::broadcast::error::RecvError;

use crate::db::{settings_keys, Storage};
use crate::nostr::announcements::app_version;
use crate::rt::time::{Duration, Instant};

/// The Android ABI a build was compiled for, which is the APK a release
/// names it by (`mostro-vX.Y.Z-<abi>.apk`).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum AndroidAbi {
    /// 64-bit ARM, `arm64-v8a`.
    Arm64V8a,
    /// 32-bit ARM, `armeabi-v7a`.
    ArmeabiV7a,
}

/// A release newer than this build.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct AvailableUpdate {
    /// `MAJOR.MINOR.PATCH`, digits and dots only: safe to put in a link.
    pub version: String,
    /// The version this build carries, for the notice to name next to it.
    pub installed: String,
    /// The ABI of this build when it is one of the two Android APKs a
    /// release ships; `None` on every other platform.
    pub android_abi: Option<AndroidAbi>,
}

/// The update this install has been told about, or `None`. Read from the
/// store, so it answers at launch before any relay does. Never on web, which
/// is deployed from `main` and has nothing to install.
pub async fn get_available_update() -> Result<Option<AvailableUpdate>> {
    if cfg!(target_arch = "wasm32") {
        return Ok(None);
    }
    let Some(db) = crate::db::app_db::db() else {
        return Ok(None);
    };
    let _store = STORE.lock().await;
    Ok(stored_update(db, &app_version()).await?.map(to_update))
}

fn to_update(version: Version) -> AvailableUpdate {
    AvailableUpdate {
        version: version.to_string(),
        installed: app_version().to_string(),
        android_abi: android_abi(),
    }
}

/// The ABI this build was compiled for, on Android.
fn android_abi() -> Option<AndroidAbi> {
    if !cfg!(target_os = "android") {
        return None;
    }
    abi_of(std::env::consts::ARCH)
}

/// The APK ABI of a Rust target architecture, for the two a release ships.
fn abi_of(arch: &str) -> Option<AndroidAbi> {
    match arch {
        "aarch64" => Some(AndroidAbi::Arm64V8a),
        "arm" => Some(AndroidAbi::ArmeabiV7a),
        _ => None,
    }
}

// ── The stored version ────────────────────────────────────────────────────────

/// Held across a read of the stored version and what follows from it, by the
/// getter and by the lookup: the getter drops a version the build has
/// reached, and must not drop the newer one a lookup wrote in between.
static STORE: tokio::sync::Mutex<()> = tokio::sync::Mutex::const_new(());

/// The stored release when it is still ahead of `current`. One the installed
/// build has reached is dropped here: updating is what clears the notice.
async fn stored_update<S: Storage + ?Sized>(db: &S, current: &Version) -> Result<Option<Version>> {
    let Some(raw) = db
        .get_setting(settings_keys::APP_UPDATE_LATEST_VERSION)
        .await?
    else {
        return Ok(None);
    };
    match Version::parse(&raw) {
        Ok(stored) if stored > *current => Ok(Some(stored)),
        _ => {
            db.delete_setting(settings_keys::APP_UPDATE_LATEST_VERSION)
                .await?;
            Ok(None)
        }
    }
}

/// Record `found`, the highest release the relays hold, and say what the
/// notice shows now. A lookup that found an older release than the one
/// stored changes nothing: one relay behind the others must not withdraw a
/// notice.
async fn record_release<S: Storage + ?Sized>(
    db: &S,
    found: &Version,
    current: &Version,
) -> Result<Option<Version>> {
    let stored = stored_update(db, current).await?;
    let ahead = found > current && stored.as_ref().is_none_or(|stored| found > stored);
    if !ahead {
        return Ok(stored);
    }
    db.set_setting(
        settings_keys::APP_UPDATE_LATEST_VERSION,
        &found.to_string(),
    )
    .await?;
    Ok(Some(found.clone()))
}

// ── The lookup ────────────────────────────────────────────────────────────────

/// After a lookup that found a release, the next one waits this long:
/// releases are days apart and each lookup opens a connection to Zapstore's
/// relay.
const RECHECK_AFTER_ANSWER: Duration = Duration::from_secs(6 * 60 * 60);

/// After a lookup no relay answered, or whose answer could not be stored,
/// the next trigger may try again this soon.
const RECHECK_AFTER_SILENCE: Duration = Duration::from_secs(10 * 60);

/// When the next lookup may run. Held for the whole lookup, so two triggers
/// at once are one lookup.
static NEXT_LOOKUP: tokio::sync::Mutex<Option<Instant>> = tokio::sync::Mutex::const_new(None);

/// Ask the relays for the latest release and tell Dart if it is news. Called
/// when the pool comes online and on resume, detached: nothing waits for it.
/// Does nothing on web, while another lookup runs, or before the next one is
/// due.
pub(crate) async fn check_for_update() {
    if cfg!(target_arch = "wasm32") {
        return;
    }
    let Ok(mut next_lookup) = NEXT_LOOKUP.try_lock() else {
        return;
    };
    if next_lookup.is_some_and(|due| Instant::now() < due) {
        return;
    }
    let Some(db) = crate::db::app_db::db() else {
        return;
    };
    let pool = crate::api::nostr::get_pool().ok().map(|pool| pool.client());
    let found = crate::nostr::app_update::find_latest_release(pool.as_deref()).await;
    let recorded = match &found {
        Some(found) => {
            let _store = STORE.lock().await;
            Some(record_release(db, found, &app_version()).await)
        }
        None => None,
    };
    *next_lookup = Some(Instant::now() + recheck_after(recorded.as_ref()));
    let (Some(found), Some(recorded)) = (found, recorded) else {
        log::debug!("[app-update] no release answered");
        return;
    };
    match recorded {
        Ok(update) => {
            log::info!("[app-update] latest release {found}, notice: {update:?}");
            emit(update.map(to_update));
        }
        Err(e) => log::warn!("[app-update] recording release {found} failed: {e}"),
    }
}

/// How long the next lookup waits, given what this one recorded: the long
/// wait only once a release is stored, so a failed write is tried again soon.
fn recheck_after<T, E>(recorded: Option<&std::result::Result<T, E>>) -> Duration {
    match recorded {
        Some(Ok(_)) => RECHECK_AFTER_ANSWER,
        Some(Err(_)) | None => RECHECK_AFTER_SILENCE,
    }
}

// ── Stream ────────────────────────────────────────────────────────────────────

/// Each item is the whole answer, so a lagging subscriber loses nothing by
/// skipping to the newest.
const CHANNEL_CAPACITY: usize = 4;

fn tx() -> &'static broadcast::Sender<Option<AvailableUpdate>> {
    static TX: std::sync::OnceLock<broadcast::Sender<Option<AvailableUpdate>>> =
        std::sync::OnceLock::new();
    TX.get_or_init(|| broadcast::channel(CHANNEL_CAPACITY).0)
}

fn emit(update: Option<AvailableUpdate>) {
    // An error only means nobody is listening yet.
    let _ = tx().send(update);
}

/// The available update, every time a lookup settles it.
pub struct AvailableUpdateStream {
    rx: broadcast::Receiver<Option<AvailableUpdate>>,
}

impl AvailableUpdateStream {
    /// The next answer; a lag skips to the newest rather than ending the
    /// stream.
    pub async fn next(&mut self) -> Result<Option<AvailableUpdate>> {
        loop {
            match self.rx.recv().await {
                Ok(update) => return Ok(update),
                Err(RecvError::Lagged(_)) => continue,
                Err(RecvError::Closed) => bail!("AvailableUpdateStream closed: sender dropped"),
            }
        }
    }
}

/// Subscribe before the first [`get_available_update`], so an answer landing
/// in between is not missed.
pub fn on_available_update_changed() -> AvailableUpdateStream {
    AvailableUpdateStream {
        rx: tx().subscribe(),
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::db::sqlite::SqliteStorage;
    use std::sync::atomic::{AtomicU32, Ordering};

    async fn store() -> SqliteStorage {
        static COUNTER: AtomicU32 = AtomicU32::new(0);
        let n = COUNTER.fetch_add(1, Ordering::Relaxed);
        let path =
            std::env::temp_dir().join(format!("mostro_app_update_{}_{n}.db", std::process::id()));
        let _ = std::fs::remove_file(&path);
        SqliteStorage::open(path.to_str().unwrap()).await.unwrap()
    }

    fn version(raw: &str) -> Version {
        Version::parse(raw).unwrap()
    }

    async fn stored(db: &SqliteStorage) -> Option<String> {
        db.get_setting(settings_keys::APP_UPDATE_LATEST_VERSION)
            .await
            .unwrap()
    }

    #[tokio::test]
    async fn a_newer_release_is_recorded_and_shown() {
        // Arrange
        let db = store().await;

        // Act
        let notice = record_release(&db, &version("2.2.0"), &version("2.1.3"))
            .await
            .unwrap();

        // Assert
        assert_eq!(notice, Some(version("2.2.0")));
        assert_eq!(stored(&db).await.as_deref(), Some("2.2.0"));
    }

    #[tokio::test]
    async fn the_installed_release_is_not_an_update() {
        // Arrange
        let db = store().await;

        for found in ["2.1.3", "2.1.2"] {
            // Act
            let notice = record_release(&db, &version(found), &version("2.1.3"))
                .await
                .unwrap();

            // Assert
            assert_eq!(notice, None, "{found}");
            assert_eq!(stored(&db).await, None, "{found}");
        }
    }

    #[tokio::test]
    async fn a_relay_behind_the_others_does_not_withdraw_the_notice() {
        // Arrange: 2.2.0 is known; a later lookup only reaches a relay that
        // still holds 2.1.4.
        let db = store().await;
        let current = version("2.1.3");
        record_release(&db, &version("2.2.0"), &current)
            .await
            .unwrap();

        // Act
        let notice = record_release(&db, &version("2.1.4"), &current)
            .await
            .unwrap();

        // Assert
        assert_eq!(notice, Some(version("2.2.0")));
        assert_eq!(stored(&db).await.as_deref(), Some("2.2.0"));
    }

    #[tokio::test]
    async fn the_notice_shows_from_the_store_before_any_lookup() {
        // Arrange
        let db = store().await;
        record_release(&db, &version("2.2.0"), &version("2.1.3"))
            .await
            .unwrap();

        // Act
        let notice = stored_update(&db, &version("2.1.3")).await.unwrap();

        // Assert
        assert_eq!(notice, Some(version("2.2.0")));
    }

    #[tokio::test]
    async fn updating_clears_the_notice() {
        // Arrange: the notice was for 2.2.0, and that build now runs.
        let db = store().await;
        record_release(&db, &version("2.2.0"), &version("2.1.3"))
            .await
            .unwrap();

        // Act
        let notice = stored_update(&db, &version("2.2.0")).await.unwrap();

        // Assert
        assert_eq!(notice, None);
        assert_eq!(stored(&db).await, None);
    }

    #[tokio::test]
    async fn a_stored_value_that_is_not_a_version_is_dropped() {
        // Arrange
        let db = store().await;
        db.set_setting(settings_keys::APP_UPDATE_LATEST_VERSION, "soon")
            .await
            .unwrap();

        // Act
        let notice = stored_update(&db, &version("2.1.3")).await.unwrap();

        // Assert
        assert_eq!(notice, None);
        assert_eq!(stored(&db).await, None);
    }

    #[tokio::test]
    async fn the_notice_survives_an_identity_wipe() {
        // Arrange: a new identity is still on the old build.
        let db = store().await;
        record_release(&db, &version("2.2.0"), &version("2.1.3"))
            .await
            .unwrap();

        // Act
        db.clear_identity_data().await.unwrap();

        // Assert
        assert_eq!(stored(&db).await.as_deref(), Some("2.2.0"));
    }

    #[test]
    fn a_release_that_could_not_be_stored_is_looked_up_again_soon() {
        // Arrange
        let stored: std::result::Result<(), ()> = Ok(());
        let failed: std::result::Result<(), ()> = Err(());

        // Act + Assert
        assert_eq!(recheck_after(Some(&stored)), RECHECK_AFTER_ANSWER);
        assert_eq!(recheck_after(Some(&failed)), RECHECK_AFTER_SILENCE);
        assert_eq!(recheck_after::<(), ()>(None), RECHECK_AFTER_SILENCE);
    }

    #[test]
    fn the_abi_is_the_apk_a_release_ships_for_that_architecture() {
        // Act + Assert
        assert_eq!(abi_of("aarch64"), Some(AndroidAbi::Arm64V8a));
        assert_eq!(abi_of("arm"), Some(AndroidAbi::ArmeabiV7a));
        assert_eq!(abi_of("x86_64"), None);
    }
}
