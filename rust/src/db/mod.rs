pub mod app_db;
/// The web attachment cache's eviction rule; compiled everywhere for the
/// same reason as `trade_json`.
#[cfg_attr(not(target_arch = "wasm32"), allow(dead_code))]
pub mod blob_cache;
#[cfg(target_arch = "wasm32")]
pub mod indexeddb;
pub mod schema;
pub mod seeds;
#[cfg(not(target_arch = "wasm32"))]
pub mod sqlite;
/// Used by the IndexedDB backend; compiled everywhere so its unit tests run
/// natively, where the trait implementation that calls it does not exist.
#[cfg_attr(not(target_arch = "wasm32"), allow(dead_code))]
pub mod trade_json;
#[cfg(target_arch = "wasm32")]
pub mod web_lock;

use anyhow::Result;

/// Keys used in the generic key-value settings store.
///
/// Collected here so the namespace is greppable in one place: the store has no
/// schema, so a typo in a key string is a silently-lost preference rather than
/// a compile error.
pub mod settings_keys {
    /// Active Mostro node pubkey (hex). Written through the dedicated
    /// [`super::Storage::save_active_mostro_pubkey`] accessor.
    pub const ACTIVE_MOSTRO_PUBKEY: &str = "active_mostro_pubkey";

    /// Nodes the user switched away from that may still send a payout claim,
    /// JSON map of pubkey (hex) → unix seconds until which they stay on the
    /// kind-14 filter (docs/ANTI_ABUSE_BOND.md §6.4).
    pub const BOND_CLAIM_RETAINED_NODES: &str = "bond_claim_retained_nodes";

    /// The single restore snapshot stored before they were kept per node
    /// ([`RESTORE_SNAPSHOT_PREFIX`], #812). It does not say which node's
    /// trades it describes, so the history pass drops it. Identity-scoped
    /// like them.
    pub const RESTORE_SNAPSHOT: &str = "restore_snapshot";

    /// What the last restore of each node reported as in progress, as JSON
    /// ([`crate::mostro::restore_history::RestoreSnapshot`]), one key per
    /// node (#812): a restore describes only the trades of the node it was
    /// sent to. Identity-scoped: its trade-index floor and live set describe
    /// the identity that ran the restore, and read against the next one they
    /// wipe its live trades as history (#614).
    pub const RESTORE_SNAPSHOT_PREFIX: &str = "restore_snapshot:";

    /// The user's own reputation as each node last reported it (`user-info`),
    /// JSON map of node pubkey (hex) →
    /// [`crate::api::my_reputation::MyReputation`] with the identity that
    /// asked. Identity-scoped: it is that identity's reputation.
    pub const MY_REPUTATION: &str = "my_reputation";

    /// The reputation attestation the identity exported last and has not
    /// imported yet, as the event JSON it came in
    /// (`api::reputation_transfer`). One slot for all nodes. It names the
    /// requested destination — the identity itself, or another one the user
    /// carries it to. Identity-scoped: the export bound the source account to
    /// that destination on this identity's request, so it is of no use to
    /// the next identity.
    pub const PENDING_REPUTATION_ATTESTATION: &str = "pending_reputation_attestation";

    /// When a stale sweep that may wipe first ran on a version that wipes the
    /// finished trade rows without a node that no restore or daemon message
    /// adopted (#813), unix seconds. They are wiped 72 h after it, not after
    /// their own start: they are weeks old, and only those started before it.
    /// Written once. Identity-scoped: the rows are that identity's.
    pub const UNADOPTED_ROWS_SINCE: &str = "unadopted_rows_since";

    // ── Push notifications (docs/PUSH_NOTIFICATIONS.md §7.1, §8.1) ──────────

    /// The master toggle, `"true"` / `"false"`; absent reads as enabled.
    pub const PUSH_ENABLED: &str = "push_enabled";
    /// The device token Dart last handed over, so a restart can unregister
    /// before the device hands one over again.
    pub const PUSH_TOKEN: &str = "push_token";
    /// The platform of [`PUSH_TOKEN`]: `android`, `ios` or `web`.
    pub const PUSH_PLATFORM: &str = "push_platform";
    /// Every trade pubkey registered with the push server, JSON map of
    /// pubkey (hex) → [`crate::mostro::push::PushRegistration`].
    pub const PUSH_REGISTRATIONS: &str = "push_registrations";
    /// Nodes the push server operator refused, JSON map of node (hex) →
    /// unix seconds of the `403`; each entry clears per §7.1.
    pub const PUSH_NODE_REFUSALS: &str = "push_node_refusals";

    // ── Announcements (specs/006-announcement-channel §7) ────────────────────

    /// The Announcements toggle, `"true"` / `"false"`; absent reads as
    /// enabled. Device-scoped, like the push toggle: it says whether this
    /// install opens the announcement subscription, not anything about a user.
    pub const ANNOUNCEMENTS_ENABLED: &str = "announcements_enabled";

    // ── Update notice (specs/007-update-notice) ──────────────────────────────

    /// The highest version this app was seen released at, `MAJOR.MINOR.PATCH`
    /// (`api::app_update`), kept so the notice shows at launch before a relay
    /// answers. Dropped once the installed version reaches it. Device-scoped,
    /// deliberately absent from [`IDENTITY_SCOPED_PREFIXES`] and
    /// [`IDENTITY_SCOPED_KEYS`]: it says what build this install runs, not
    /// anything about a user, and a new identity is still on the old build.
    pub const APP_UPDATE_LATEST_VERSION: &str = "app_update_latest_version";

    /// User-added Mostro nodes, JSON array of `crate::api::nodes::CustomNode`.
    /// The trusted registry is compiled in (`crate::config::TRUSTED_MOSTRO_NODES`);
    /// only user additions are persisted.
    pub const CUSTOM_MOSTRO_NODES: &str = "custom_mostro_nodes";

    /// Cached kind 0 display metadata for known Mostro nodes, JSON map of
    /// pubkey (hex) → `crate::api::nodes::NodeMetadata`. Refreshed opportunistically
    /// by `refresh_mostro_node_metadata`; stale entries are acceptable.
    pub const MOSTRO_NODE_METADATA: &str = "mostro_node_metadata";

    /// Cached kind 38385 instance events of known Mostro nodes, JSON map of
    /// pubkey (hex) → `crate::api::node_stats::CachedNodeInfo` (the event's
    /// `created_at` and raw tags). Lets the node selector paint fee, range,
    /// currencies, custody and bond before any relay answers; refreshed at
    /// startup and by every `fetch_mostro_node_stats`.
    pub const MOSTRO_NODE_INFO: &str = "mostro_node_info";

    /// Developer escrow-mode override — `"auto"` or `"force_cashu"`.
    /// See [`crate::mostro::escrow_mode::EscrowModeOverride`].
    pub const ESCROW_MODE_OVERRIDE: &str = "escrow_mode_override";

    /// Developer mint-URL override, pointing Cashu at a local mint instead of
    /// the one the node advertises.
    pub const CASHU_MINT_URL_OVERRIDE: &str = "cashu_mint_url_override";

    /// The mint the Cashu wallet is bound to, chosen by the user. A device
    /// preference, independent of the active node: a node switch never changes
    /// it (docs/cashu/README.md §1.2, C2).
    pub const CASHU_WALLET_MINT_URL: &str = "cashu_wallet_mint_url";

    /// The identity (pubkey hex) an older install's shared Cashu proof store
    /// belongs to: recorded at the first identity load after the upgrade, so
    /// only that identity ever adopts it (`api::cashu::claim_legacy_store`).
    pub const CASHU_LEGACY_STORE_OWNER: &str = "cashu_legacy_store_owner";

    /// Per-order chat `since` cursor — the `created_at` (unix seconds, decimal
    /// string) of the newest accepted outer chat event, clamped to the local
    /// clock. Full key is `chat_cursor:<order_id>`; build it with
    /// [`chat_cursor`]. Bounds the chat subscription backlog so a flood is
    /// never re-downloaded on restart (protocol chat spec, issue #246).
    pub const CHAT_CURSOR_PREFIX: &str = "chat_cursor:";

    /// Build the settings key holding the chat `since` cursor for `order_id`.
    pub fn chat_cursor(order_id: &str) -> String {
        format!("{CHAT_CURSOR_PREFIX}{order_id}")
    }

    /// Per-order solver pubkey (hex) for the dispute chat.
    pub const DISPUTE_ADMIN_PREFIX: &str = "dispute_admin:";

    /// Build the settings key holding the dispute solver's pubkey for
    /// `order_id`.
    ///
    /// The dispute record itself stays in memory by design — status and
    /// resolution are re-derivable from daemon events. This pubkey is not: it
    /// arrives exactly once, in `admin-took-dispute`, and without it the
    /// dispute chat keys cannot be derived again after a restart.
    pub fn dispute_admin(order_id: &str) -> String {
        format!("{DISPUTE_ADMIN_PREFIX}{order_id}")
    }

    /// Per-order time the current dispute solver was assigned (the
    /// `created_at` of its `admin-took-dispute`), stored as
    /// `<unix seconds>:<solver pubkey hex>`.
    pub const DISPUTE_ADMIN_AT_PREFIX: &str = "dispute_admin_at:";

    /// Build the settings key holding when the dispute solver of `order_id`
    /// was assigned. A dispute can change solver (a takeover), and the
    /// catch-up channel replays every assignment in no guaranteed order, so
    /// after a restart this is what tells an older one apart.
    pub fn dispute_admin_at(order_id: &str) -> String {
        format!("{DISPUTE_ADMIN_AT_PREFIX}{order_id}")
    }

    /// Per-order prefix for the node a dispute belongs to (hex): the node
    /// that sent its `admin-took-dispute`. Only that node's Serbero
    /// announcement labels its solvers (#637).
    pub const DISPUTE_NODE_PREFIX: &str = "dispute_node:";

    /// Build the settings key holding the node of `order_id`'s dispute.
    pub fn dispute_node(order_id: &str) -> String {
        format!("{DISPUTE_NODE_PREFIX}{order_id}")
    }

    /// Per-order marker that *this* side opened the dispute.
    pub const DISPUTE_MINE_PREFIX: &str = "dispute_mine:";

    /// Build the settings key marking the dispute on `order_id` as opened by
    /// this side. Like the solver pubkey, the origin is not re-derivable from
    /// daemon events after a restart (PR #256 review), so it is persisted
    /// alongside and read back by rehydration. Presence is the value.
    pub fn dispute_mine(order_id: &str) -> String {
        format!("{DISPUTE_MINE_PREFIX}{order_id}")
    }

    /// Per-order marker that this side sent the dispute's solver the chat
    /// key (#415). The value is the solver's pubkey (hex): a takeover brings
    /// a solver who never got it, so the marker only counts for that solver.
    pub const DISPUTE_KEY_SHARED_PREFIX: &str = "dispute_key_shared:";

    /// Build the settings key marking that `order_id`'s chat key went to its
    /// dispute solver. Persisted so a restart never offers to send it twice.
    pub fn dispute_key_shared(order_id: &str) -> String {
        format!("{DISPUTE_KEY_SHARED_PREFIX}{order_id}")
    }

    /// Every persisted key of `order_id`'s dispute: what
    /// `api::disputes::clear_dispute_keys` deletes, and what rehydration
    /// looks for on a finished order. One list, so a key added to it is both
    /// cleared and swept.
    pub fn dispute_keys(order_id: &str) -> [String; 5] {
        [
            dispute_admin(order_id),
            dispute_admin_at(order_id),
            dispute_node(order_id),
            dispute_mine(order_id),
            dispute_key_shared(order_id),
        ]
    }

    /// Per-order status replay cursor — the `created_at` (unix seconds,
    /// decimal string) of the newest daemon message whose status write was
    /// applied, clamped to the local clock. Full key is
    /// `status_cursor:<order_id>`; build it with [`status_cursor`].
    pub const STATUS_CURSOR_PREFIX: &str = "status_cursor:";

    /// Build the settings key holding the status replay cursor for `order_id`.
    ///
    /// Same shape and purpose as [`chat_cursor`], for the other channel: the
    /// global kind-14 subscription carries no `since`, so every start replays
    /// the node's full history, and relays serve stored events newest-first.
    /// Without a durable high-water mark the oldest message in that backlog is
    /// applied last and wins, walking a trade's status back to where it began.
    ///
    /// Deliberately **not** cleared with the trade row: a cancel before the
    /// trade went active wipes that row (`cancellation_wipes_history`), and the
    /// cursor is precisely what still refuses the older messages afterwards.
    /// One tiny row per order ever traded, like the chat cursor.
    pub fn status_cursor(order_id: &str) -> String {
        format!("{STATUS_CURSOR_PREFIX}{order_id}")
    }

    /// Prefix of [`invoice_step_start`] keys.
    pub const INVOICE_STEP_PREFIX: &str = "invoice_step_start:";

    /// Per-order start of the current invoice step
    /// (`<status>:<unix secs>:<trade_index>`, node clock), written only by the
    /// AddInvoice / PayInvoice arms. Unlike [`status_cursor`], later messages
    /// for the same step never advance it, so the invoice screens' countdown
    /// cannot be pushed out.
    ///
    /// `trade_index` is the generation the message was addressed to, and it
    /// decides before the timestamp does: a step belongs to one trade, not to
    /// one status, so a later take opens a new step even though its status is
    /// `WaitingBuyerInvoice` again, and a message for a superseded key never
    /// walks the current start backwards (`next_step_start`, issue #567).
    /// Values written before the generation existed carry two fields and are
    /// replaced by the first message that can name its own.
    ///
    /// The generation identifies a **taker's** take, since a taker derives a
    /// key per take. A maker keeps one key for the whole life of the order,
    /// so nothing in the value distinguishes their takes: the key is deleted
    /// instead when the daemon puts the order back on the book
    /// (`resync_republished_maker_order`), and when the row is wiped.
    pub fn invoice_step_start(order_id: &str) -> String {
        format!("{INVOICE_STEP_PREFIX}{order_id}")
    }

    /// Prefix of [`payout_amount`] keys.
    pub const PAYOUT_AMOUNT_PREFIX: &str = "payout_amount:";

    /// Per-order sats the node pays the buyer (`<sats>:<unix secs>:<trade_index>`),
    /// the amount the payout invoice must carry: `amount - fee`. Written only
    /// from the two messages that carry it, `add-invoice` and
    /// `hold-invoice-payment-accepted`; the order's Kind 38383 events and a
    /// restore's `orders` reply carry the order amount instead, so neither
    /// touches it.
    ///
    /// Kept out of the status machinery on purpose: an `add-invoice` replayed
    /// after a restore is older than the status the restore wrote and its
    /// status is refused, but its amount is still the only one there is.
    /// `trade_index` is the generation, as in [`invoice_step_start`], and the
    /// key is deleted with it.
    pub fn payout_amount(order_id: &str) -> String {
        format!("{PAYOUT_AMOUNT_PREFIX}{order_id}")
    }

    /// Prefix of [`payout_route`] keys.
    pub const PAYOUT_ROUTE_PREFIX: &str = "payout_route:";

    /// Per-order record of every destination the buyer's payout was sent to
    /// from this device, and what became of each (#823): JSON written by
    /// `mostro::payout_route`. `trade_index` inside it is the generation, as
    /// in [`invoice_step_start`]: a later take starts a new record, and the
    /// key is deleted with the row and when a maker's order goes back to the
    /// book.
    pub fn payout_route(order_id: &str) -> String {
        format!("{PAYOUT_ROUTE_PREFIX}{order_id}")
    }

    /// Per-order tombstone marking the trade row as deleted **on purpose** —
    /// by the pre-active cancel wipe (`cancellation_wipes_history`) or by the
    /// stale sweeper — so a daemon message for an order with no row can tell
    /// "removed deliberately" (replay noise, drop it) from "never persisted"
    /// (a confirmation timeout, where the message is the only recovery signal
    /// there is). Full key is `trade_wiped:<order_id>`; build it with
    /// [`trade_wiped`]. See issue #394.
    ///
    /// The value is `<wiped_at>:<trade_index>`. `wiped_at` is the wipe's unix
    /// timestamp (decimal): the Canceled event's `created_at` where an event
    /// drove the wipe, the local clock in the sweeper, which acts on public
    /// book state and has no event — never compare it against the status
    /// cursor, whose timestamps come from a different rule. `trade_index` is
    /// the dead row's trade key index: the tombstone covers that generation
    /// and older, so a later take of the same order — a different trade —
    /// classifies `NeverWritten` and stays recoverable (`tombstone_covers`,
    /// review round 2).
    ///
    /// Cleared whenever a trade row is (re)created for the order id — a
    /// canceled order can be legitimately re-taken (`persist_trade_row`).
    pub const TRADE_WIPED_PREFIX: &str = "trade_wiped:";

    /// Every per-order key family above. The single identity-scoped keys
    /// ([`IDENTITY_SCOPED_KEYS`]) are dropped by name next to them.
    /// All of it describes trades of the identity that wrote it, so
    /// [`super::Storage::clear_identity_data`] drops it with the rows. What
    /// is left in the store is device preference: the active node, custom
    /// nodes, node caches, push token and toggle, developer overrides.
    pub const IDENTITY_SCOPED_PREFIXES: [&str; 12] = [
        CHAT_CURSOR_PREFIX,
        DISPUTE_ADMIN_PREFIX,
        DISPUTE_ADMIN_AT_PREFIX,
        DISPUTE_NODE_PREFIX,
        DISPUTE_MINE_PREFIX,
        DISPUTE_KEY_SHARED_PREFIX,
        STATUS_CURSOR_PREFIX,
        INVOICE_STEP_PREFIX,
        PAYOUT_AMOUNT_PREFIX,
        PAYOUT_ROUTE_PREFIX,
        TRADE_WIPED_PREFIX,
        RESTORE_SNAPSHOT_PREFIX,
    ];

    /// The single keys that describe the identity, not the device, dropped
    /// with [`IDENTITY_SCOPED_PREFIXES`] by
    /// [`super::Storage::clear_identity_data`].
    pub const IDENTITY_SCOPED_KEYS: [&str; 5] = [
        BOND_CLAIM_RETAINED_NODES,
        RESTORE_SNAPSHOT,
        MY_REPUTATION,
        PENDING_REPUTATION_ATTESTATION,
        UNADOPTED_ROWS_SINCE,
    ];

    /// Build the settings key of the restore snapshot of `node` (hex).
    pub fn restore_snapshot(node: &str) -> String {
        format!("{RESTORE_SNAPSHOT_PREFIX}{}", node.to_ascii_lowercase())
    }

    /// Build the settings key marking `order_id`'s trade row as wiped.
    pub fn trade_wiped(order_id: &str) -> String {
        format!("{TRADE_WIPED_PREFIX}{order_id}")
    }

    /// A deleted identity's data wipe has not succeeded yet (issue #555):
    /// recorded before the deletion gives anything up
    /// (`api::identity::record_wipe_intent`) and cleared by the wipe that
    /// succeeds. While it holds, the previous identity's rows may still be
    /// on disk: the next identity creation or import retries the wipe and
    /// clears it (`api::identity::retry_pending_wipe`). The value is the
    /// deleted identity's public key: reloading that identity means the rows
    /// are its own, and the marker goes without a wipe
    /// (`api::identity::release_own_wipe_marker`).
    ///
    /// Device-scoped, deliberately absent from [`IDENTITY_SCOPED_PREFIXES`]
    /// and [`IDENTITY_SCOPED_KEYS`]: the wipe that would drop it is the wipe
    /// that may fail, and the marker must outlive the identity swap to drive
    /// the retry.
    pub const IDENTITY_WIPE_PENDING: &str = "identity_wipe_pending";
}

/// Storage trait — implemented by both SQLite (native) and IndexedDB (WASM).
///
/// **Send-safety note**: `#[allow(async_fn_in_trait)]` is used here instead of
/// the `async-trait` crate. The compiler does NOT automatically require the
/// returned futures to be `Send`. Callers that hold `Arc<dyn Storage>` across
/// `.await` points on a multi-threaded executor must ensure concrete
/// implementations return `Send` futures (both `SqliteStorage` and
/// `IndexedDbStorage` do, because `sqlx` and the underlying async runtimes
/// produce `Send` futures). If this trait is ever used with a non-`Send`
/// backend the bound should be relaxed or `#[async_trait]` adopted.
#[allow(async_fn_in_trait)]
pub trait Storage: Send + Sync {
    async fn save_order(&self, order: &crate::api::types::OrderInfo) -> Result<()>;
    async fn get_order(&self, id: &str) -> Result<Option<crate::api::types::OrderInfo>>;
    async fn delete_order(&self, id: &str) -> Result<()>;
    async fn list_orders(&self) -> Result<Vec<crate::api::types::OrderInfo>>;

    /// Insert or replace the row keyed by [`TradeInfo::id`] — the row's own
    /// id, **not** the order's, and sometimes but not always a different
    /// value (see [`crate::api::types::TradeInfo::id`]). This is the only
    /// method that keys on it: everything that looks a trade up does so by
    /// `order.id`, which is correct whether or not the two happen to match.
    /// Replacing a row therefore requires the same `id` the row was saved
    /// with, which is why a rebuild carries it forward rather than minting a
    /// new one.
    async fn save_trade(&self, trade: &crate::api::types::TradeInfo) -> Result<()>;
    async fn list_trades(&self) -> Result<Vec<crate::api::types::TradeInfo>>;

    async fn save_message(&self, msg: &crate::api::types::ChatMessage) -> Result<()>;
    async fn list_messages(&self, trade_id: &str) -> Result<Vec<crate::api::types::ChatMessage>>;
    /// Unread messages across all trades, including closed or removed trades.
    /// Notification recovery must not depend on a live chat subscription.
    async fn list_unread_messages(&self) -> Result<Vec<crate::api::types::ChatMessage>>;
    async fn mark_messages_read(&self, trade_id: &str) -> Result<()>;
    /// Delete every chat message of the order `order_id` (`trade_id` holds
    /// the order id): the peer's and the dispute's alike. Other orders'
    /// messages stay. No-op when it has none.
    async fn delete_messages_for_order(&self, order_id: &str) -> Result<()>;

    /// `true` if a message with this id was already accepted and stored.
    ///
    /// This is the **durable inner-event-id dedup** required by the chat spec:
    /// both parties hold `K_sign`, so either can re-wrap a previously received
    /// inner event inside a fresh outer one ("I sent the fiat", replayed). An
    /// in-memory LRU is not enough — an evicted entry makes the message
    /// replayable again — so the check must reach persisted history.
    async fn message_exists(&self, id: &str) -> Result<bool>;

    async fn save_relay(&self, relay: &crate::api::types::RelayInfo) -> Result<()>;
    async fn delete_relay(&self, url: &str) -> Result<()>;
    async fn list_relays(&self) -> Result<Vec<crate::api::types::RelayInfo>>;

    async fn save_identity(&self, identity: &crate::api::types::IdentityInfo) -> Result<()>;
    async fn get_identity(&self) -> Result<Option<crate::api::types::IdentityInfo>>;

    async fn save_queued_message(&self, msg: &crate::queue::outbox::QueuedMessage) -> Result<()>;
    async fn list_queued_messages(&self) -> Result<Vec<crate::queue::outbox::QueuedMessage>>;
    async fn update_queued_message_status(
        &self,
        id: &str,
        status: crate::api::types::QueuedMessageStatus,
    ) -> Result<()>;
    async fn delete_queued_message(&self, id: &str) -> Result<()>;

    // ── Trade key index ──────────────────────────────────────────────────────

    /// Persist the BIP-32 key index used for `order_id`.
    async fn save_trade_key(&self, order_id: &str, key_index: u32) -> Result<()>;

    /// Retrieve the BIP-32 key index for `order_id`, or `None` if not found.
    async fn get_trade_key(&self, order_id: &str) -> Result<Option<u32>>;

    /// Reverse lookup: find the order ID associated with a given trade key index.
    async fn get_order_id_by_trade_index(&self, key_index: u32) -> Result<Option<String>>;

    /// Delete the trade key entry for `order_id`.
    async fn delete_trade_key(&self, order_id: &str) -> Result<()>;

    /// Delete the current identity and everything it produced: its row, its
    /// trade-key mappings, trades, chat messages and their cached
    /// attachments, payout claims, the outbound queue, the cached order book
    /// (its `is_mine` marks are the identity's) and the per-order settings
    /// ([`settings_keys::IDENTITY_SCOPED_PREFIXES`] and
    /// [`settings_keys::IDENTITY_SCOPED_KEYS`]). Used on identity deletion:
    /// a new user must start as on a fresh install (issue #533). Relays,
    /// the node choice and preferences stay — they belong to the device.
    ///
    /// All of it or none of it: the identity row and the mappings go in the
    /// same transaction as the rows, so a wipe that fails leaves the identity
    /// able to act on the trades it kept (review of #573).
    async fn clear_identity_data(&self) -> Result<()>;

    // ── Settings / Mostro node ────────────────────────────────────────────────

    /// Read a value from the generic key-value settings store, or `None` when
    /// the key was never written.
    ///
    /// The store is for small, self-contained preferences — anything with
    /// structure gets its own table. See [`settings_keys`] for the keys in use.
    async fn get_setting(&self, key: &str) -> Result<Option<String>>;

    /// Write a value to the generic key-value settings store, replacing any
    /// previous value for `key`.
    async fn set_setting(&self, key: &str, value: &str) -> Result<()>;

    /// Remove a key from the generic settings store. Absent keys are not an
    /// error — clearing an unset preference is a no-op by design.
    async fn delete_setting(&self, key: &str) -> Result<()>;

    /// Persist the active Mostro node's pubkey (hex). This is the *identity* of
    /// the selected node — node metadata (kind 0 / 38385) is a separate concern.
    async fn save_active_mostro_pubkey(&self, pubkey: &str) -> Result<()>;

    /// Return the persisted active Mostro node pubkey, or `None` if the user has
    /// not selected one (callers fall back to the compiled-in default).
    async fn get_active_mostro_pubkey(&self) -> Result<Option<String>>;

    /// Look up a persisted trade by the order ID it is associated with.
    async fn get_trade_by_order_id(
        &self,
        order_id: &str,
    ) -> Result<Option<crate::api::types::TradeInfo>>;

    /// Delete a persisted trade by the order ID it is associated with.
    ///
    /// Chat messages are keyed separately (`messages.trade_id` holds the
    /// order id, no FK) and are deliberately NOT touched here. No-op when
    /// no matching trade exists.
    async fn delete_trade_by_order_id(&self, order_id: &str) -> Result<()>;

    /// Replace every persisted trade of `order_id` with `trade`, in ONE
    /// transaction: either the order ends up with exactly `trade`, or it
    /// keeps the rows it had — never neither, whatever fails and even if the
    /// process dies halfway. For a new take that supersedes a row an earlier
    /// take of the same order left behind (#566).
    ///
    /// May refuse with an `Err` and change nothing when it cannot isolate the
    /// replacement from other writers — on the web, when the browser grants
    /// no origin-wide lock. Callers retry.
    async fn replace_trades_for_order(
        &self,
        order_id: &str,
        trade: &crate::api::types::TradeInfo,
    ) -> Result<()>;

    /// Update the order ID inside a persisted trade (e.g. local UUID → daemon UUID).
    ///
    /// Loads the trade whose `order.id == old_order_id`, replaces `order.id`
    /// with `new_order_id`, and re-saves it. No-op when no matching trade exists.
    async fn update_trade_order_id(&self, old_order_id: &str, new_order_id: &str) -> Result<()>;

    /// Update fields on a persisted trade identified by `order.id`.
    ///
    /// Applies the provided mutations and re-saves. No-op when no matching
    /// trade exists.
    async fn update_trade_fields(
        &self,
        order_id: &str,
        status: Option<crate::api::types::OrderStatus>,
        hold_invoice: Option<String>,
        amount_sats: Option<u64>,
    ) -> Result<()>;

    /// Write the slice a take priced out of a range order — `fiat_amount`
    /// and `amount_sats` exactly as given, `None` clearing the field — on the
    /// trade identified by `order.id`. The range bounds are left alone. No-op
    /// when no matching trade exists.
    async fn set_trade_range_slice(
        &self,
        order_id: &str,
        fiat_amount: Option<f64>,
        amount_sats: Option<u64>,
    ) -> Result<()>;

    /// Persist the counterparty (taker) reputation snapshot on a trade
    /// identified by `order.id` (issue #305). No-op when no matching trade
    /// exists. `days` saturates at `u32::MAX`; a full-privacy taker sends no
    /// snapshot, so this is only called when one was carried. `since` is the
    /// Unix timestamp of the taker's first trade (`None` from daemons that
    /// predate it), stored as `peer_since` next to `peer_days`.
    async fn update_trade_peer_reputation(
        &self,
        order_id: &str,
        rating: f64,
        reviews: u32,
        days: u32,
        since: Option<i64>,
    ) -> Result<()>;

    /// Replace the anti-abuse bond attached to a trade (`$.bond`), keeping
    /// every other field. Used for the bond's own transitions — requested,
    /// re-requested, locked, released — which move no other trade field.
    async fn update_trade_bond(
        &self,
        order_id: &str,
        bond: &crate::api::types::BondInfo,
    ) -> Result<()>;

    /// Set the durable "local user rated this trade" marker (`rated_at`, unix
    /// seconds) on the trade identified by `order.id` (issue #339). Written
    /// after `submit_rating` publishes so the rated state and the
    /// duplicate-rating guard survive a restart. No-op when no matching trade
    /// exists.
    async fn mark_trade_rated(&self, order_id: &str, rated_at: i64) -> Result<()>;

    /// Record when the trade identified by `order.id` completed
    /// (`$.completed_at`, unix seconds), unless it already has a time: the
    /// first write wins, so a replayed `success` never moves it. It dates the
    /// peer chat's grace window (issue #642). No-op when no matching trade
    /// exists.
    async fn mark_trade_completed(&self, order_id: &str, completed_at: i64) -> Result<()>;

    /// Record when the escrow of the trade identified by `order.id` locked
    /// (`$.escrow_locked_at`, unix seconds) and the node that said so
    /// (`$.escrow_node`), unless the row already holds an older time: the
    /// oldest wins, so a replayed or re-sent message never moves it. No-op
    /// when no matching trade exists.
    async fn mark_escrow_locked(&self, order_id: &str, locked_at: i64, node: &str) -> Result<()>;

    /// Forget the escrow lock of the trade identified by `order.id`
    /// (`$.escrow_locked_at` and `$.escrow_node` back to null), so the next
    /// take of a republished maker order records its own. No-op when no
    /// matching trade exists.
    async fn clear_escrow_lock(&self, order_id: &str) -> Result<()>;

    /// Record who asked to cancel an active trade cooperatively
    /// (`$.cooperative_cancel_state`) on the trade identified by `order.id`.
    /// The status is left alone: the protocol has no cancel-requested status,
    /// the trade goes on until the counterparty also cancels. No-op when no
    /// matching trade exists.
    async fn set_cooperative_cancel_state(
        &self,
        order_id: &str,
        state: crate::api::types::CooperativeCancelState,
    ) -> Result<()>;

    /// Reset to unknown (`""`) the node of the trade row `row_id` when its
    /// node is still `node` (ignoring case) — read from `order.node_pubkey`,
    /// else from the legacy `order.creator_pubkey`, which the same write
    /// drops. Every other field stays as stored, so a write that landed
    /// since the caller's read survives. A missing row stays missing, and an
    /// empty `node` matches nothing. Returns whether it changed the row.
    async fn forget_trade_node(&self, row_id: &str, node: &str) -> Result<bool>;

    /// Give `node` to the trade rows of `order_id` whose node is unknown
    /// (`""` or absent, under either name) and whose `trade_key_index` is
    /// `trade_index`: a restore on `node` named that order with that index
    /// (#813). The reverse of [`Self::forget_trade_node`]: only the node
    /// changes, a row that knows its node is never moved, and an empty `node`
    /// matches nothing. Returns whether it changed a row.
    async fn adopt_trade_node(&self, order_id: &str, trade_index: u32, node: &str) -> Result<bool>;

    /// Persist the counterparty's trade pubkey on the trade identified by
    /// `order.id` (issue #334). Written when a daemon message reveals it, for
    /// both roles — the trade row is the durable peer record; the in-memory
    /// session is only a cache. Callers must pass a non-empty pubkey: this
    /// method never clears an already-known counterparty. No-op when no
    /// matching trade exists.
    async fn update_trade_counterparty(
        &self,
        order_id: &str,
        counterparty_pubkey: &str,
    ) -> Result<()>;

    // ── Bond payout claims (docs/ANTI_ABUSE_BOND.md §6.4) ───────────────────

    /// Insert or replace the claim keyed by its `(node_pubkey, order_id)`.
    async fn save_bond_claim(&self, claim: &crate::api::types::BondClaim) -> Result<()>;

    /// The claim a node issued for an order, if any.
    async fn get_bond_claim(
        &self,
        node_pubkey: &str,
        order_id: &str,
    ) -> Result<Option<crate::api::types::BondClaim>>;

    /// Every claim, most recently changed first.
    async fn list_bond_claims(&self) -> Result<Vec<crate::api::types::BondClaim>>;

    /// Remove one claim. No-op when absent.
    async fn delete_bond_claim(&self, node_pubkey: &str, order_id: &str) -> Result<()>;

    // ── Announcements (specs/006-announcement-channel §5.4) ─────────────────
    //
    // Device-scoped: [`Self::clear_identity_data`] leaves them alone, since
    // they are addressed to the install, not to a user. The defaults keep
    // nothing, for stores with no cache: announcements then show only while
    // a relay serves them. SQLite and IndexedDB both implement all three.

    /// Insert or replace the announcement at its address.
    async fn save_announcement(
        &self,
        _announcement: &crate::nostr::announcement_reader::StoredAnnouncement,
    ) -> Result<()> {
        Ok(())
    }

    /// Every stored announcement, newest `created_at` first.
    async fn list_announcements(
        &self,
    ) -> Result<Vec<crate::nostr::announcement_reader::StoredAnnouncement>> {
        Ok(Vec::new())
    }

    /// Remove the announcement at `address`. No-op when absent.
    async fn delete_announcement(&self, _address: &str) -> Result<()> {
        Ok(())
    }

    // ── Chat attachment cache (#589) ──────────────────────────────────────────

    /// Keep an attachment's blob, **still encrypted**, under its SHA-256, so
    /// it is not downloaded again. Decrypted bytes are never stored: the cache
    /// is as unreadable as the copy on the Blossom server. Identity-scoped —
    /// [`Self::clear_identity_data`] empties it.
    ///
    /// The default keeps nothing, for stores that have no cache: a miss only
    /// costs a download. SQLite and IndexedDB both implement it.
    async fn save_attachment_blob(&self, _sha256: &str, _blob: &[u8]) -> Result<()> {
        Ok(())
    }

    /// The encrypted blob cached under `sha256`, if any.
    async fn get_attachment_blob(&self, _sha256: &str) -> Result<Option<Vec<u8>>> {
        Ok(None)
    }

    // ── Node pictures (`crate::node_pictures`) ──────────────────────────────
    //
    // Each registry node's kind 0 picture as downloaded, keyed by the node's
    // pubkey, with the URL it came from. Device-scoped:
    // [`Self::clear_identity_data`] leaves them alone. The defaults keep
    // nothing, for stores with no cache: the UI then loads the picture from
    // its URL. SQLite and IndexedDB both implement all four.

    /// Insert or replace `pubkey`'s picture.
    async fn save_node_picture(&self, _pubkey: &str, _url: &str, _bytes: &[u8]) -> Result<()> {
        Ok(())
    }

    /// `pubkey`'s stored picture, if any.
    async fn get_node_picture(
        &self,
        _pubkey: &str,
    ) -> Result<Option<crate::api::types::MostroNodePicture>> {
        Ok(None)
    }

    /// The URL of every stored picture, by node pubkey, without the bytes.
    async fn list_node_picture_urls(&self) -> Result<std::collections::HashMap<String, String>> {
        Ok(std::collections::HashMap::new())
    }

    /// Remove `pubkey`'s picture. No-op when absent.
    async fn delete_node_picture(&self, _pubkey: &str) -> Result<()> {
        Ok(())
    }
}
