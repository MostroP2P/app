pub mod announcements;
pub mod app_update;
pub mod bond;
pub mod bridge_handler;
pub mod cashu;
pub mod device_clock;
pub mod disputes;
pub mod escrow;
pub mod escrow_deadline;
pub mod identity;
pub mod invoice;
pub mod logging;
pub mod messages;
pub mod my_reputation;
pub mod node_link;
pub mod node_stats;
pub mod nodes;
pub mod nostr;
pub mod nwc;
pub mod order_link;
pub mod orders;
pub mod push;
pub mod reputation;
pub mod reputation_transfer;
pub mod restore_progress;
pub mod settings;
pub mod support;
pub mod trade_touch;
pub mod types;

pub fn get_app_version() -> String {
    env!("CARGO_PKG_VERSION").to_string()
}

/// Initialise the persistent store.
///
/// Must be called once on app startup **before** taking orders or sending
/// invoices.  On native platforms pass the absolute path to the SQLite file
/// (e.g. `<app_documents_dir>/mostro.db`).  On WASM `path` is used as the
/// IndexedDB database name.
///
/// Subsequent calls are no-ops.
pub async fn init_db(path: String) -> anyhow::Result<()> {
    crate::db::app_db::init_db(&path).await
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The pubspec version, without the `+build` suffix.
    ///
    /// `include_str!` rather than reading the file at runtime: the path is
    /// resolved against this source file, so the assertion holds regardless of
    /// the working directory the test happens to run from.
    fn pubspec_version() -> String {
        let pubspec = include_str!("../../../pubspec.yaml");
        let line = pubspec
            .lines()
            .find(|l| l.starts_with("version:"))
            .expect("pubspec.yaml has no top-level `version:` line");
        line.trim_start_matches("version:")
            .trim()
            .split('+')
            .next()
            .unwrap()
            .to_string()
    }

    /// `get_app_version` is what `min_version` / `max_version` announcement
    /// bounds compare against and what the About screen shows, so the crate
    /// version and the shipped app version must be the same number. They live
    /// in two files that nothing else keeps in step — this is what notices when
    /// one is bumped and the other is not.
    #[test]
    fn app_version_matches_pubspec() {
        assert_eq!(
            get_app_version(),
            pubspec_version(),
            "rust/Cargo.toml `version` and pubspec.yaml `version` have drifted; \
             bump both in the same commit"
        );
    }

    /// The build number belongs to the store listing, not to version
    /// comparison: semver excludes build metadata from precedence, so a bound
    /// carrying one would silently compare equal to one without.
    #[test]
    fn app_version_carries_no_build_number() {
        assert!(!get_app_version().contains('+'));
    }

    /// flutter_rust_bridge's default handler runs every non-async API function
    /// on a web-worker pool, while async ones run on the browser's main thread.
    /// Both reach the same `std::sync` locks, including the one behind every
    /// opaque object, and a contended lock on the main thread traps with
    /// "Atomics.wait cannot be called in this context" — a blank page or a
    /// dead bridge (#294). The bridge must go through this crate's handler.
    #[test]
    fn bridge_does_not_use_the_default_handler() {
        let generated = include_str!("../frb_generated.rs");
        assert!(
            !generated.contains("frb_generated_default_handler!"),
            "frb_generated.rs installs flutter_rust_bridge's default handler, which runs \
             non-async API functions on web workers (#294)"
        );
    }
}
