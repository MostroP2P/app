/// Settings API — user preferences management.
///
/// Holds the in-memory settings store and exposes typed getters/setters
/// that validate inputs before accepting them.  Changes are broadcast to
/// any active [`SettingsStream`] so the UI can react without polling.
use anyhow::{bail, Result};
use std::sync::OnceLock;
use tokio::sync::broadcast::error::RecvError;
use tokio::sync::{broadcast, RwLock};

use crate::api::types::{AppSettings, ThemeMode};
use crate::db::Storage;

// ── SettingsStore ─────────────────────────────────────────────────────────────

struct SettingsStore {
    settings: RwLock<AppSettings>,
    tx: broadcast::Sender<AppSettings>,
}

impl SettingsStore {
    fn new() -> Self {
        let (tx, _) = broadcast::channel(32);
        Self {
            settings: RwLock::new(AppSettings {
                theme: ThemeMode::Dark,
                language: "en".to_string(),
                default_fiat_code: None,
                default_lightning_address: None,
                logging_enabled: false,
                privacy_mode: false,
            }),
            tx,
        }
    }

    async fn read(&self) -> AppSettings {
        let mut s = self.settings.read().await.clone();
        // Sync privacy_mode from authoritative source.
        s.privacy_mode = crate::api::reputation::get_privacy_mode();
        s
    }

    async fn write_with<F>(&self, f: F) -> AppSettings
    where
        F: FnOnce(&mut AppSettings),
    {
        let mut guard = self.settings.write().await;
        f(&mut guard);
        let mut snapshot = guard.clone();
        snapshot.privacy_mode = crate::api::reputation::get_privacy_mode();
        snapshot
    }

    fn notify(&self, snapshot: AppSettings) {
        let _ = self.tx.send(snapshot);
    }
}

// ── Global singleton ──────────────────────────────────────────────────────────

static SETTINGS_STORE: OnceLock<SettingsStore> = OnceLock::new();

fn store() -> &'static SettingsStore {
    SETTINGS_STORE.get_or_init(SettingsStore::new)
}

// ── Validation helpers ────────────────────────────────────────────────────────

/// Supported BCP-47 language codes.
///
/// **Keep in sync** with the Flutter side: `AppLocalizations.supportedLocales`
/// in `lib/l10n/` (or the `flutter_localizations` delegate configuration).
/// Both lists must be updated together when adding a new language.
const SUPPORTED_LOCALES: &[&str] = &["en", "es", "it", "fr", "de", "nl", "pt", "ca"];

fn validate_locale(locale: &str) -> Result<()> {
    if SUPPORTED_LOCALES.contains(&locale) {
        Ok(())
    } else {
        bail!(
            "UnsupportedLocale: '{}' is not supported; must be one of {:?}",
            locale,
            SUPPORTED_LOCALES
        )
    }
}

/// Validates a currency code: 3 to 5 uppercase ASCII letters. Three for an
/// ISO 4217 fiat; a stablecoin code from the protocol book's list (`USDT`,
/// `USDC`, `DOC`, later `EURC`) runs to four (app#884).
fn validate_fiat_code(code: &str) -> Result<()> {
    let valid = (3..=5).contains(&code.len()) && code.chars().all(|c| c.is_ascii_uppercase());
    if valid {
        Ok(())
    } else {
        bail!(
            "InvalidFiatCode: '{}' must be 3 to 5 uppercase ASCII letters (ISO 4217 or a stablecoin code)",
            code
        )
    }
}

/// Validates a Lightning Address (LUD-16 `user@domain.tld`) by the rule a
/// take applies to it, `invoice::classify`: a default saved here but refused
/// there would fail every buy from the take screen (PR #824 review).
fn validate_lightning_address(address: &str) -> Result<()> {
    if matches!(
        crate::api::invoice::classify(address),
        crate::api::types::PaymentDestination::LightningAddress(_)
    ) {
        return Ok(());
    }
    bail!(
        "InvalidLightningAddress: '{}' must be in user@domain.tld format",
        address
    )
}

/// A node pubkey the way the active node is stored: validated, lowercase hex.
///
/// Lowercase because the node registry compares pubkeys as lowercase hex, and
/// an uppercase active key would read as unknown there (auto-imported
/// duplicate, never flagged active, undeletable).
///
/// **Errors**: `InvalidPubkey` if `pubkey` is not a valid 64-char hex key.
fn normalize_node_pubkey(pubkey: &str) -> Result<String> {
    let pubkey = pubkey.to_lowercase();
    nostr_sdk::prelude::PublicKey::from_hex(&pubkey)
        .map_err(|e| anyhow::anyhow!("InvalidPubkey: {e}"))?;
    Ok(pubkey)
}

// ── Public API ────────────────────────────────────────────────────────────────

/// Return current settings with `privacy_mode` mirrored from the Identity layer.
pub async fn get_settings() -> Result<AppSettings> {
    Ok(store().read().await)
}

/// Update the application theme.
pub async fn set_theme(theme: ThemeMode) -> Result<()> {
    let snapshot = store().write_with(|s| s.theme = theme).await;
    store().notify(snapshot);
    Ok(())
}

/// Update the display language.
///
/// **Errors**: `UnsupportedLocale` if `locale` is not one of `en|es|it|fr|de|nl`.
pub async fn set_language(locale: String) -> Result<()> {
    validate_locale(&locale)?;
    let snapshot = store().write_with(|s| s.language = locale).await;
    store().notify(snapshot);
    Ok(())
}

/// Set or clear the default fiat currency code.
///
/// **Errors**: `InvalidFiatCode` if `code` is Some but not 3 to 5 uppercase letters (an ISO 4217
/// fiat or a stablecoin code).
pub async fn set_default_fiat_code(code: Option<String>) -> Result<()> {
    if let Some(ref c) = code {
        validate_fiat_code(c)?;
    }
    let snapshot = store().write_with(|s| s.default_fiat_code = code).await;
    store().notify(snapshot);
    Ok(())
}

/// Set or clear the default Lightning Address.
///
/// Saved without surrounding whitespace or a `lightning:` prefix: a take
/// sends it as it is.
///
/// **Errors**: `InvalidLightningAddress` if `address` is Some but malformed.
pub async fn set_default_lightning_address(address: Option<String>) -> Result<()> {
    let normalized = address.map(|a| crate::api::invoice::normalize(&a).to_string());
    if let Some(ref a) = normalized {
        validate_lightning_address(a)?;
    }
    let snapshot = store()
        .write_with(|s| s.default_lightning_address = normalized)
        .await;
    store().notify(snapshot);
    Ok(())
}

/// Return the currently active Mostro node pubkey (override or default).
/// Mortsom test environment only: every order this client creates asks
/// the daemon to expire it `secs` after creation (`MORTSOM_ORDER_EXPIRY_SECS`),
/// so a scenario about the daemon's pending-order clock does not wait out
/// the daemon's hour-granular default. `None` restores that default. The
/// daemon caps the value by its `max_expiration_days`.
pub fn set_test_order_expiry(secs: Option<u64>) {
    // Bounded so `now + secs` stays a valid unix time: a value past
    // `i64::MAX` would wrap the requested expiry into the past.
    let bounded = secs.filter(|s| *s > 0 && i64::try_from(*s).is_ok());
    crate::config::set_order_expiry_override(bounded);
}

pub fn get_mostro_pubkey() -> String {
    crate::config::active_mostro_pubkey()
}

/// Activate a Mostro node by pubkey — the single entry point for node selection.
///
/// Validates the hex pubkey, persists it as the active node's identity,
/// updates the in-memory override so outgoing events target the new node
/// immediately, and re-targets the live order-book / Mostro-reply
/// subscriptions (clearing stale orders and refreshing PoW) to it, and asks
/// it for the user's own reputation in the background.
///
/// Pass `DEFAULT_MOSTRO_PUBKEY` to return to the default node.
///
/// **Errors**: `InvalidPubkey` if `pubkey` is not a valid 64-char hex key.
pub async fn set_active_mostro_node(pubkey: String) -> Result<()> {
    let pubkey = normalize_node_pubkey(&pubkey)?;
    let previous = crate::config::active_mostro_pubkey();

    {
        // Same lock as the node registry: without it, a concurrent
        // remove_custom_mostro_node could pass its is-active check and then
        // save a list missing the key this call is about to activate.
        let _guard = crate::api::nodes::registry_lock().lock().await;
        if let Some(db) = crate::db::app_db::db() {
            db.save_active_mostro_pubkey(&pubkey).await?;
        }
        crate::config::set_active_mostro_pubkey(Some(pubkey.clone()));
    }
    // Before the refresh drops the previous node's cached policy: a node the
    // user traded on may still owe them a payout claim (§6.4).
    if !previous.eq_ignore_ascii_case(&pubkey) {
        crate::api::bond::retain_previous_node(&previous).await;
    }
    crate::api::orders::refresh_subscriptions_for_active_node().await;
    // Each node keeps its own users: the reputation shown is the new node's.
    crate::api::my_reputation::spawn_refresh("node switch");
    // Selecting a node is the user's "try again" for a push-server refusal
    // of that node (docs/PUSH_NOTIFICATIONS.md §7.1).
    crate::api::push::clear_node_refusal(&pubkey).await;
    Ok(())
}

/// Load the persisted active Mostro node pubkey into the in-memory override.
///
/// Call once at startup, after `init_db` and **before** the relay pool starts
/// subscribing, so the first order-book / Mostro-reply subscription already
/// targets the user's selected node. No-op when nothing has been persisted
/// (the compiled-in default then applies) or when the DB is unavailable.
pub async fn rehydrate_active_mostro_node() -> Result<()> {
    if let Some(db) = crate::db::app_db::db() {
        if let Some(pubkey) = db.get_active_mostro_pubkey().await? {
            crate::config::set_active_mostro_pubkey(Some(pubkey));
        }
    }
    Ok(())
}

/// Toggle the in-memory logging flag (not persisted to disk).
///
/// Applies the global log filter synchronously, so the change takes effect on
/// the next record rather than when the async store update lands.
///
/// When a Tokio runtime is available the store update is dispatched
/// asynchronously and the broadcast notification is sent.  When there is no
/// runtime (e.g. during synchronous tests) we fall back to a blocking write;
/// the broadcast notification is skipped in that path but the flag is always
/// set.
#[cfg(not(target_arch = "wasm32"))]
pub fn set_logging_enabled(enabled: bool) {
    crate::api::logging::set_verbose_logging(enabled);

    // Note: the async path is fire-and-forget (spawn); callers that call
    // get_settings() immediately after may not yet see the updated flag
    // (eventually consistent).  The sync fallback applies the change inline.
    match tokio::runtime::Handle::try_current() {
        Ok(handle) => {
            handle.spawn(async move {
                let snapshot = store().write_with(|s| s.logging_enabled = enabled).await;
                store().notify(snapshot);
            });
        }
        Err(_) => {
            // No async runtime — update the flag synchronously.
            // Notification is intentionally skipped here (best-effort).
            store().settings.blocking_write().logging_enabled = enabled;
        }
    }
}

// wasm has no Tokio runtime handle; the single-threaded executor is always
// present, so dispatch onto it directly.
#[cfg(target_arch = "wasm32")]
pub fn set_logging_enabled(enabled: bool) {
    crate::api::logging::set_verbose_logging(enabled);
    crate::rt::spawn(async move {
        let snapshot = store().write_with(|s| s.logging_enabled = enabled).await;
        store().notify(snapshot);
    });
}

// ── Stream ────────────────────────────────────────────────────────────────────

/// A stream that emits [`AppSettings`] whenever any setting changes.
pub struct SettingsStream {
    rx: broadcast::Receiver<AppSettings>,
}

impl SettingsStream {
    /// Poll for the next settings-changed event.
    ///
    /// [`RecvError::Lagged`] is handled gracefully — dropped snapshots are
    /// skipped and the loop continues rather than terminating the stream.
    pub async fn next(&mut self) -> Result<AppSettings> {
        loop {
            match self.rx.recv().await {
                Ok(settings) => return Ok(settings),
                Err(RecvError::Lagged(_)) => continue,
                Err(RecvError::Closed) => {
                    bail!("SettingsStream closed: channel sender dropped")
                }
            }
        }
    }
}

/// Subscribe to settings-changed events.
pub fn on_settings_changed() -> SettingsStream {
    let rx = store().tx.subscribe();
    SettingsStream { rx }
}

// ── Tests ─────────────────────────────────────────────────────────────────────

#[cfg(test)]
mod tests {
    use super::*;
    use std::sync::Mutex;

    /// Serialize tests that mutate the global store to avoid interference.
    fn settings_lock() -> &'static Mutex<()> {
        static LOCK: OnceLock<Mutex<()>> = OnceLock::new();
        LOCK.get_or_init(|| Mutex::new(()))
    }

    #[tokio::test]
    async fn get_settings_returns_defaults() {
        let _g = settings_lock().lock().unwrap();
        let s = get_settings().await.unwrap();
        assert_eq!(s.language, "en");
        assert!(s.default_fiat_code.is_none());
        assert!(s.default_lightning_address.is_none());
    }

    #[tokio::test]
    async fn set_language_valid() {
        let _g = settings_lock().lock().unwrap();
        set_language("es".to_string()).await.unwrap();
        let s = get_settings().await.unwrap();
        assert_eq!(s.language, "es");
        // Restore
        set_language("en".to_string()).await.unwrap();
    }

    #[tokio::test]
    async fn set_language_invalid_rejected() {
        let err = set_language("xx".to_string()).await.unwrap_err();
        assert!(err.to_string().contains("UnsupportedLocale"));
    }

    #[tokio::test]
    async fn set_default_fiat_code_valid() {
        let _g = settings_lock().lock().unwrap();
        set_default_fiat_code(Some("USD".to_string()))
            .await
            .unwrap();
        let s = get_settings().await.unwrap();
        assert_eq!(s.default_fiat_code.as_deref(), Some("USD"));
        set_default_fiat_code(None).await.unwrap();
    }

    #[tokio::test]
    async fn set_default_fiat_code_lowercase_rejected() {
        let err = set_default_fiat_code(Some("usd".to_string()))
            .await
            .unwrap_err();
        assert!(err.to_string().contains("InvalidFiatCode"));
    }

    /// A stablecoin code is four letters (`USDT`, `EURC`); the rule stays
    /// upper-case letters only and refuses anything over five.
    #[test]
    fn fiat_code_accepts_stablecoin_codes() {
        for code in ["USD", "DOC", "USDT", "USDC", "EURC", "ABCDE"] {
            assert!(validate_fiat_code(code).is_ok(), "{code}");
        }
        for code in ["", "US", "usdt", "USD1", "USDT ", "ABCDEF"] {
            let err = validate_fiat_code(code).unwrap_err();
            assert!(err.to_string().contains("InvalidFiatCode"), "{code}");
        }
    }

    #[tokio::test]
    async fn set_default_fiat_code_none_clears() {
        let _g = settings_lock().lock().unwrap();
        set_default_fiat_code(Some("EUR".to_string()))
            .await
            .unwrap();
        set_default_fiat_code(None).await.unwrap();
        let s = get_settings().await.unwrap();
        assert!(s.default_fiat_code.is_none());
    }

    #[tokio::test]
    async fn set_default_lightning_address_valid() {
        let _g = settings_lock().lock().unwrap();
        set_default_lightning_address(Some("alice@example.com".to_string()))
            .await
            .unwrap();
        let s = get_settings().await.unwrap();
        assert_eq!(
            s.default_lightning_address.as_deref(),
            Some("alice@example.com")
        );
        set_default_lightning_address(None).await.unwrap();
    }

    #[tokio::test]
    async fn set_default_lightning_address_invalid_rejected() {
        let err = set_default_lightning_address(Some("notanaddress".to_string()))
            .await
            .unwrap_err();
        assert!(err.to_string().contains("InvalidLightningAddress"));
    }

    #[test]
    fn a_default_is_saved_only_if_a_take_would_send_it() {
        // A take judges the default with `invoice::classify`: one Settings
        // saves but the take refuses fails every buy from the take screen
        // (PR #824 review).
        for input in [
            "alice@example.com",
            "Alice@Example.COM",
            "alice.bob+tips_1@pay-me.example.co",
            "alice!@example.com",
            "alice bob@example.com",
            "alice@example.1",
            "alice@example.c",
            "alice@example",
            "alice@exa_mple.com",
            "@example.com",
            "a@b@example.com",
        ] {
            let take_sends = matches!(
                crate::api::invoice::classify(input),
                crate::api::types::PaymentDestination::LightningAddress(_)
            );
            assert_eq!(
                validate_lightning_address(input).is_ok(),
                take_sends,
                "{input}"
            );
        }
    }

    #[tokio::test]
    async fn a_default_is_saved_without_its_lightning_scheme() {
        // The take sends the saved default as it is: a `lightning:` prefix
        // left on it would reach the node.
        let _g = settings_lock().lock().unwrap();
        set_default_lightning_address(Some(" lightning:alice@example.com ".to_string()))
            .await
            .unwrap();
        let s = get_settings().await.unwrap();
        assert_eq!(
            s.default_lightning_address.as_deref(),
            Some("alice@example.com")
        );
        set_default_lightning_address(None).await.unwrap();
    }

    #[test]
    fn a_node_key_is_normalized_to_lowercase() {
        // The node registry compares pubkeys as lowercase hex; an uppercase
        // active key would read as unknown there.
        let upper = crate::config::DEFAULT_MOSTRO_PUBKEY.to_uppercase();
        assert_eq!(
            normalize_node_pubkey(&upper).unwrap(),
            crate::config::DEFAULT_MOSTRO_PUBKEY
        );
    }

    /// The test above never sees the switch itself (see the next one), so
    /// this pins that the switch persists and activates only the normalized
    /// key: rebinding `pubkey` shadows the caller's before either happens.
    #[test]
    fn the_node_switch_uses_the_normalized_key() {
        let source = include_str!("settings.rs");
        // Production only, or this test's own text would answer for it.
        let production = source
            .split("\n#[cfg(test)]\nmod tests {")
            .next()
            .expect("split always yields a first chunk");
        let start = production
            .find("pub async fn set_active_mostro_node")
            .expect("the node switch exists");
        let body = &production[start..];
        let body = &body[..body.find("\n}\n").expect("the node switch ends")];

        let normalized = body
            .find("let pubkey = normalize_node_pubkey(&pubkey)?;")
            .expect("rebinds the key to its normalized form");
        let persisted = body.find("save_active_mostro_pubkey(&pubkey)");
        let activated = body.find("set_active_mostro_pubkey(Some(pubkey");

        assert!(normalized < persisted.expect("persists the key"));
        assert!(normalized < activated.expect("activates the key"));
    }

    /// Each node keeps its own users, so a switch asks the new node for the
    /// user's reputation (issue #755) — after the key is active, or the
    /// request would go to the node being left.
    #[test]
    fn the_node_switch_refreshes_the_users_reputation() {
        let source = include_str!("settings.rs");
        let production = source
            .split("\n#[cfg(test)]\nmod tests {")
            .next()
            .expect("split always yields a first chunk");
        let start = production
            .find("pub async fn set_active_mostro_node")
            .expect("the node switch exists");
        let body = &production[start..];
        let body = &body[..body.find("\n}\n").expect("the node switch ends")];

        let activated = body
            .find("set_active_mostro_pubkey(Some(pubkey")
            .expect("activates the key");
        let refreshed = body
            .find("crate::api::my_reputation::spawn_refresh(")
            .expect("refreshes the user's reputation");
        assert!(activated < refreshed);
    }

    /// A node switch empties the process-wide order book and rewrites the
    /// active node, and every test in the binary shares both. Run from here,
    /// it emptied the book under
    /// `the_sweep_clears_the_step_start_of_a_republished_maker_order`, which
    /// then failed at random under the full parallel suite. Test what the
    /// switch does to its input, never the switch itself.
    #[test]
    fn no_test_here_switches_the_active_node() {
        let source = include_str!("settings.rs");
        let tests = source
            .split("\n#[cfg(test)]\nmod tests {")
            .nth(1)
            .expect("the test module");
        // Split so that this line does not match itself.
        let switch = concat!("set_active_mostro_node", "(");
        assert!(
            !tests.contains(switch),
            "a test here drives a real node switch, which empties the order \
             book every other test shares"
        );
    }

    #[tokio::test]
    async fn settings_stream_receives_change() {
        let _g = settings_lock().lock().unwrap();
        let mut stream = on_settings_changed();
        // Set theme to trigger a broadcast.
        set_theme(ThemeMode::Light).await.unwrap();
        let received = stream.next().await.unwrap();
        assert_eq!(received.theme, ThemeMode::Light);
        // Restore
        set_theme(ThemeMode::Dark).await.unwrap();
    }

    #[tokio::test]
    async fn all_supported_locales_accepted() {
        let _g = settings_lock().lock().unwrap();
        for locale in SUPPORTED_LOCALES {
            set_language(locale.to_string()).await.unwrap();
        }
        // Restore
        set_language("en".to_string()).await.unwrap();
    }

    /// `all_supported_locales_accepted` loops over `SUPPORTED_LOCALES` itself, so it
    /// cannot notice a locale missing from it. This compares the list with the
    /// translation files the Flutter side is generated from.
    #[test]
    fn supported_locales_match_the_arb_files() {
        let l10n = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../lib/l10n");
        let mut from_arb: Vec<String> = std::fs::read_dir(&l10n)
            .expect("lib/l10n is readable")
            .filter_map(|entry| {
                let name = entry.ok()?.file_name().into_string().ok()?;
                let code = name.strip_prefix("app_")?.strip_suffix(".arb")?;
                (code.len() == 2).then(|| code.to_string())
            })
            .collect();
        from_arb.sort();
        let mut supported: Vec<String> = SUPPORTED_LOCALES.iter().map(|s| s.to_string()).collect();
        supported.sort();
        assert_eq!(supported, from_arb, "SUPPORTED_LOCALES must equal the app_*.arb files");
    }
}
