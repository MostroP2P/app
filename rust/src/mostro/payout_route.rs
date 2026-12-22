//! Where the buyer's payout was sent, and what became of each destination
//! (#823).
//!
//! This device keeps its own record of what it submitted — the Lightning
//! address sent with the take, each invoice or address sent afterwards, with
//! how it was chosen — and marks each one from the node's payout messages:
//!
//! | message | applies to the latest open destination |
//! |---|---|
//! | `payment-failed` (first failure only) | `Retrying`, with the node's attempt count and its reason, if any |
//! | `add-invoice` on a settled escrow | `Failed`: the node gave up and wants another |
//! | `purchase-completed` | `Paid` |
//!
//! "Open" is `Submitted` or `Retrying`; every other outcome is final, so a
//! replayed message finds nothing left to mark. The callers also apply the
//! status cursor first, so a message older than one already applied never
//! reaches here.
//!
//! The messages name no destination, so at most one should be open. When
//! the node acknowledges a submission, every earlier open one is `Replaced`:
//! the node took the new one in its place. A submission the node never
//! answered leaves the earlier one open too, and then a payment cannot be
//! told apart: every open one becomes `MaybePaid` rather than a guess
//! (PR #824 review).
//!
//! A node that sends its payout proof with `purchase-completed` (#978) names
//! the invoice it paid ([`with_proof`]). Only an invoice this device
//! recorded sending makes it evidence: its wallet alone could reveal the
//! preimage. That destination is then `Paid` and `verified`, every
//! candidate sent before it `Replaced` and every one sent after it `Unpaid`,
//! and the record is settled: no message without a proof marks another one
//! paid. Any other invoice — the one a Lightning address's server made, one
//! sent from another device — is the node's word: it is listed as a
//! `NotRecordedHere` destination of its own and changes no other. A proof
//! that does not check out leaves every candidate `ProofRefused`
//! ([`PayoutNews::ProofRefused`]). Without a proof, the rules above stand,
//! and a `Paid` they mark is the node's word too.
//!
//! The acknowledgement is recorded by the dispatcher that matches its nonce,
//! also once the caller stopped waiting, and it settles a `MaybePaid` filed
//! before it: the public `success` arrives on another subscription, so the
//! two can be written in either order.
//!
//! Stored as JSON under `payout_route:<order_id>`, scoped by the trade key
//! index like the payout amount: a later take starts a new record, and the
//! key goes with the row (`wipe_trade_row`, `clear_maker_step_start`) and
//! with the identity (`IDENTITY_SCOPED_PREFIXES`).

use std::sync::OnceLock;

use crate::api::types::{
    PayoutDestination, PayoutFailureReason, PayoutOutcome, PayoutSource, TakePayout,
};
use crate::db::Storage;

/// The stored record of one order's payout.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize, serde::Deserialize)]
pub(crate) struct PayoutRoute {
    /// The trade key the destinations belong to.
    pub trade_index: u32,
    /// What the take asked for. `None` when the record did not start at a
    /// take on this device: a maker-buyer gives every destination through
    /// `add-invoice`.
    #[serde(default)]
    pub take_payout: Option<TakePayout>,
    /// Oldest first.
    #[serde(default)]
    pub destinations: Vec<PayoutDestination>,
}

/// What a node message says about the payout in progress.
#[derive(Debug, Clone, PartialEq, Eq)]
pub(crate) enum PayoutNews {
    /// `payment-failed`: the first payment failed and the node retries,
    /// trying `attempts` times in all when it says how many. `reason`: why
    /// it failed, when the node says so (#1001).
    Retrying {
        attempts: Option<u32>,
        reason: Option<PayoutFailureReason>,
    },
    /// `add-invoice` on a settled escrow: the node gave up on it.
    Failed,
    /// `purchase-completed`: the node paid it. `amount_sats` fills the
    /// amount of a destination that did not carry one (an address).
    Paid { amount_sats: Option<u64> },
    /// `purchase-completed` with a payout proof that passed
    /// [`crate::mostro::payout_proof::verify`]: the node says it paid that
    /// invoice. `may_start`: the trade's row exists, so a record may be
    /// started for it; without one the proof only updates a record there.
    Proven {
        proof: crate::mostro::payout_proof::VerifiedProof,
        may_start: bool,
    },
    /// `purchase-completed` with a payout proof that did not check out.
    ProofRefused,
}

/// A destination as sent: what it is, how it was chosen, and what the
/// invoice itself says when it is one.
pub(crate) fn destination(
    input: &str,
    source: PayoutSource,
    wallet_name: Option<String>,
    submitted_at: i64,
    amount_hint: Option<u64>,
) -> PayoutDestination {
    let destination = crate::api::invoice::normalize(input).to_string();
    let invoice = crate::api::invoice::bolt11_facts(&destination);
    let is_lightning_address = matches!(
        crate::api::invoice::classify(&destination),
        crate::api::types::PaymentDestination::LightningAddress(_)
    );
    PayoutDestination {
        destination,
        is_lightning_address,
        source,
        wallet_name: wallet_name.filter(|name| !name.trim().is_empty()),
        submitted_at,
        amount_sats: invoice
            .as_ref()
            .and_then(|facts| facts.amount_sats)
            .or(amount_hint),
        payment_hash: invoice.map(|facts| facts.payment_hash),
        outcome: PayoutOutcome::Submitted,
        outcome_at: None,
        attempts: None,
        failure_reason: None,
        rejection: None,
        preimage: None,
        verified: false,
    }
}

/// The record after the take on trade key `trade_index` asked for
/// `take_payout`, sending `sent` when it named an address. `None` when the
/// stored record belongs to a later take and must stand.
pub(crate) fn with_take(
    stored: Option<PayoutRoute>,
    trade_index: u32,
    take_payout: TakePayout,
    sent: Option<PayoutDestination>,
) -> Option<PayoutRoute> {
    if stored.as_ref().is_some_and(|r| r.trade_index > trade_index) {
        return None;
    }
    Some(PayoutRoute {
        trade_index,
        take_payout: Some(take_payout),
        destinations: sent.into_iter().collect(),
    })
}

/// The record after `sent` went out on trade key `trade_index`. A record of
/// an earlier take is replaced; `None` when the stored one belongs to a
/// later take.
///
/// The payout proof can be filed before the send that it names, from the
/// dispatcher, while `send_invoice` is still on its way to recording it:
/// the invoice then waits as `NotRecordedHere`, and `sent` takes its place
/// with the proof, verified, instead of being listed twice.
pub(crate) fn with_destination(
    stored: Option<PayoutRoute>,
    trade_index: u32,
    sent: PayoutDestination,
) -> Option<PayoutRoute> {
    let mut route = match stored {
        Some(route) if route.trade_index > trade_index => return None,
        Some(route) if route.trade_index == trade_index => route,
        _ => PayoutRoute {
            trade_index,
            take_payout: None,
            destinations: Vec::new(),
        },
    };
    let claim = sent.payment_hash.as_deref().and_then(|hash| {
        route
            .destinations
            .iter()
            .position(|d| is_claim_of(d, hash))
            .filter(|_| !is_proven(&route))
    });
    let Some(claim) = claim else {
        route.destinations.push(sent);
        return Some(route);
    };
    let claim = route.destinations.remove(claim);
    let proof = crate::mostro::payout_proof::VerifiedProof {
        payment_request: claim.destination,
        payment_hash: claim.payment_hash.unwrap_or_default(),
        preimage: claim.preimage.unwrap_or_default(),
        amount_sats: claim.amount_sats.unwrap_or_default(),
    };
    let at = claim.outcome_at.unwrap_or(sent.submitted_at);
    route.destinations.push(sent);
    let paid = route.destinations.len() - 1;
    settle(&mut route, paid, &proof, at);
    Some(route)
}

/// The record after `news`, dated `at`, about the payout on trade key
/// `trade_index`, or `None` when it changes nothing: another trade's
/// message, no destination still open, or a step the open one already took.
pub(crate) fn with_news(
    stored: Option<PayoutRoute>,
    trade_index: u32,
    news: PayoutNews,
    at: i64,
) -> Option<PayoutRoute> {
    if let PayoutNews::Proven { proof, may_start } = news {
        return with_proof(stored, trade_index, &proof, at, may_start);
    }
    let mut route = stored.filter(|r| r.trade_index == trade_index)?;
    // The proof already said which one was paid: nothing else is news.
    if is_proven(&route) {
        return None;
    }
    if news == PayoutNews::ProofRefused {
        return with_refused_proof(route, at);
    }
    let mut open: Vec<&mut PayoutDestination> = route
        .destinations
        .iter_mut()
        .filter(|d| is_open(d))
        .collect();
    if open.is_empty() {
        return None;
    }
    // Which one the news is about only shows when one is open.
    let alone = open.len() == 1;
    let mut changed = false;
    for d in open.iter_mut() {
        match news {
            PayoutNews::Retrying { attempts, reason } => {
                // The node says it once, at the first failure.
                if d.outcome != PayoutOutcome::Submitted {
                    continue;
                }
                d.outcome = PayoutOutcome::Retrying;
                d.attempts = attempts;
                d.failure_reason = reason;
            }
            // Given up on whichever it had: none of them is paid.
            PayoutNews::Failed => d.outcome = PayoutOutcome::Failed,
            PayoutNews::Proven { .. } | PayoutNews::ProofRefused => {
                unreachable!("handled above")
            }
            PayoutNews::Paid { amount_sats } => {
                d.outcome = if alone {
                    PayoutOutcome::Paid
                } else {
                    PayoutOutcome::MaybePaid
                };
                if d.amount_sats.is_none() {
                    d.amount_sats = amount_sats;
                }
            }
        }
        d.outcome_at = Some(at);
        changed = true;
    }
    changed.then_some(route)
}

fn is_open(d: &PayoutDestination) -> bool {
    matches!(
        d.outcome,
        PayoutOutcome::Submitted | PayoutOutcome::Retrying
    )
}

/// Whether `d` may still be the destination the node paid, as far as the
/// messages without a verified proof tell: open, or marked paid by them.
fn is_candidate(d: &PayoutDestination) -> bool {
    is_open(d)
        || matches!(
            d.outcome,
            PayoutOutcome::Paid | PayoutOutcome::MaybePaid | PayoutOutcome::ProofRefused
        )
}

/// Whether a payout proof settled `route`: it named a destination this
/// device recorded.
fn is_proven(route: &PayoutRoute) -> bool {
    route.destinations.iter().any(|d| d.verified)
}

/// Whether `d` is the node's word that it paid the invoice with payment hash
/// `hash`: listed from a proof, never sent from here.
fn is_claim_of(d: &PayoutDestination, hash: &str) -> bool {
    d.source == PayoutSource::NotRecordedHere && d.payment_hash.as_deref() == Some(hash)
}

/// The record after the node's payout `proof`, dated `at`, for the trade on
/// key `trade_index`; `None` when it changes nothing: a record already
/// settled by a proof, the same proof filed again, one of a later take, or
/// no record and no row to start one for (`may_start`).
///
/// The proof wins over whatever was marked without one (#978) only where it
/// is evidence: on the invoice with its payment hash that this device
/// recorded sending ([`settle`]); of twins, the newest still a candidate.
/// Any other invoice is listed as the node's word, `NotRecordedHere`, to a
/// new record if there was none, as on a trade restored here, and changes
/// no other destination: nothing ties it to an address the node may have
/// given up on, and its signer, whoever that is, holds its preimage.
pub(crate) fn with_proof(
    stored: Option<PayoutRoute>,
    trade_index: u32,
    proof: &crate::mostro::payout_proof::VerifiedProof,
    at: i64,
    may_start: bool,
) -> Option<PayoutRoute> {
    let mut route = match stored {
        Some(route) if route.trade_index > trade_index => return None,
        Some(route) if route.trade_index == trade_index => route,
        _ if !may_start => return None,
        _ => PayoutRoute {
            trade_index,
            take_payout: None,
            destinations: Vec::new(),
        },
    };
    if is_proven(&route) {
        return None;
    }
    let hash = proof.payment_hash.as_str();
    let recorded = |d: &PayoutDestination| {
        d.source != PayoutSource::NotRecordedHere && d.payment_hash.as_deref() == Some(hash)
    };
    let paid = route
        .destinations
        .iter()
        .rposition(|d| recorded(d) && is_candidate(d))
        .or_else(|| route.destinations.iter().rposition(recorded));
    if let Some(paid) = paid {
        settle(&mut route, paid, proof, at);
        return Some(route);
    }
    if route.destinations.iter().any(|d| is_claim_of(d, hash)) {
        return None;
    }
    route.destinations.push(PayoutDestination {
        destination: proof.payment_request.clone(),
        is_lightning_address: false,
        source: PayoutSource::NotRecordedHere,
        wallet_name: None,
        // Never sent from here: the node's time of the payment.
        submitted_at: at,
        amount_sats: Some(proof.amount_sats),
        payment_hash: Some(proof.payment_hash.clone()),
        outcome: PayoutOutcome::Paid,
        outcome_at: Some(at),
        attempts: None,
        failure_reason: None,
        rejection: None,
        preimage: Some(proof.preimage.clone()),
        verified: false,
    });
    Some(route)
}

/// `route` once `proof`, dated `at`, showed that the node paid the recorded
/// destination at `paid`: it is `Paid` and verified, and of every other
/// candidate, one sent before it was `Replaced` by it, one sent after it
/// `Unpaid` — still open to a late refusal.
fn settle(
    route: &mut PayoutRoute,
    paid: usize,
    proof: &crate::mostro::payout_proof::VerifiedProof,
    at: i64,
) {
    for (index, d) in route.destinations.iter_mut().enumerate() {
        if index == paid {
            d.outcome = PayoutOutcome::Paid;
            d.verified = true;
            d.amount_sats = Some(proof.amount_sats);
            d.preimage = Some(proof.preimage.clone());
            d.rejection = None;
        } else if is_candidate(d) {
            d.outcome = if index < paid {
                PayoutOutcome::Replaced
            } else {
                PayoutOutcome::Unpaid
            };
        } else {
            continue;
        }
        d.outcome_at = Some(at);
    }
}

/// `route` after the node said it paid with a proof that did not check out,
/// at `at`: no candidate reads as paid, and one marked paid before (by the
/// public `success`) no longer does. `None` when there is none.
fn with_refused_proof(mut route: PayoutRoute, at: i64) -> Option<PayoutRoute> {
    let mut changed = false;
    for d in route
        .destinations
        .iter_mut()
        .filter(|d| is_candidate(d) && d.outcome != PayoutOutcome::ProofRefused)
    {
        d.outcome = PayoutOutcome::ProofRefused;
        d.outcome_at = Some(at);
        changed = true;
    }
    changed.then_some(route)
}

/// The record after the node acknowledged the destination `destination`,
/// sent at `submitted_at` on trade key `trade_index`: every destination
/// still open before it was replaced by it. `None` when nothing changes.
///
/// A payment can be filed first, from another task, and leave them all
/// `MaybePaid` (PR #824 review). The node took this one in their place, so
/// it paid none of the earlier ones: they are `Replaced` too, and this one
/// is `Paid` once no other is left in doubt. A record settled by a payout
/// proof does not change: the proof said which one was paid.
pub(crate) fn with_acknowledgement(
    stored: Option<PayoutRoute>,
    trade_index: u32,
    destination: &str,
    submitted_at: i64,
) -> Option<PayoutRoute> {
    let mut route = stored
        .filter(|r| r.trade_index == trade_index)
        .filter(|r| !is_proven(r))?;
    let taken = route
        .destinations
        .iter()
        .rposition(|d| d.destination == destination && d.submitted_at == submitted_at)?;
    let mut changed = false;
    for d in route.destinations[..taken]
        .iter_mut()
        .filter(|d| is_open(d) || d.outcome == PayoutOutcome::MaybePaid)
    {
        d.outcome = PayoutOutcome::Replaced;
        d.outcome_at = Some(submitted_at);
        changed = true;
    }
    let in_doubt = route
        .destinations
        .iter()
        .filter(|d| d.outcome == PayoutOutcome::MaybePaid)
        .count();
    let acknowledged = &mut route.destinations[taken];
    if in_doubt == 1 && acknowledged.outcome == PayoutOutcome::MaybePaid {
        acknowledged.outcome = PayoutOutcome::Paid;
        changed = true;
    }
    changed.then_some(route)
}

/// `route`'s destinations with the payout amount filled in where they do
/// not carry one: an address says nothing of it until the node does, and
/// the amount is the trade's, whichever destination receives it (PR #824
/// review).
fn with_payout_amount(
    mut destinations: Vec<PayoutDestination>,
    payout_sats: Option<u64>,
) -> Vec<PayoutDestination> {
    if let Some(sats) = payout_sats {
        for d in destinations.iter_mut().filter(|d| d.amount_sats.is_none()) {
            d.amount_sats = Some(sats);
        }
    }
    destinations
}

/// The record after the node refused the destination `destination`, sent
/// at `submitted_at` on trade key `trade_index`, at `at`, for `reason` (the
/// `CantDo` marker); `None` when that destination is not there or already
/// settled.
///
/// A payment filed while several were open leaves them `MaybePaid` (PR #824
/// review), and the refusal can be filed after it, from another task: the
/// node took none of this one, so it leaves the doubt, and the one left in
/// it alone is the one paid (PR #942 review). One left `Unpaid` by a payout
/// proof can still be refused: it was sent after the one paid.
pub(crate) fn with_rejection(
    stored: Option<PayoutRoute>,
    trade_index: u32,
    destination: &str,
    submitted_at: i64,
    at: i64,
    reason: &str,
) -> Option<PayoutRoute> {
    let mut route = stored.filter(|r| r.trade_index == trade_index)?;
    // The newest of that key alone: a refusal filed twice finds the one it
    // refused already settled, and must not fall through to an older twin
    // sent in the same second (PR #942 review).
    let refused = route
        .destinations
        .iter_mut()
        .rev()
        .find(|d| d.destination == destination && d.submitted_at == submitted_at)
        .filter(|d| {
            is_open(d) || matches!(d.outcome, PayoutOutcome::MaybePaid | PayoutOutcome::Unpaid)
        })?;
    let was_in_doubt = refused.outcome == PayoutOutcome::MaybePaid;
    refused.outcome = PayoutOutcome::Rejected;
    refused.outcome_at = Some(at);
    refused.rejection = Some(reason.to_string());
    if was_in_doubt {
        let mut in_doubt = route
            .destinations
            .iter_mut()
            .filter(|d| d.outcome == PayoutOutcome::MaybePaid);
        if let (Some(paid), None) = (in_doubt.next(), in_doubt.next()) {
            paid.outcome = PayoutOutcome::Paid;
        }
    }
    Some(route)
}

/// The destinations of the trade the row is on now: none when the record
/// belongs to another take. An unknown row index is not a mismatch.
pub(crate) fn destinations_for(
    stored: Option<PayoutRoute>,
    row_index: Option<u32>,
) -> Vec<PayoutDestination> {
    match stored {
        Some(route) if row_index.is_none_or(|index| index == route.trade_index) => {
            route.destinations
        }
        _ => Vec::new(),
    }
}

/// The address the take on trade key `trade_index` sent, or `Some(None)`
/// when it sent none; `None` when no take of that key was recorded here.
pub(crate) fn take_address_for(stored: &PayoutRoute, trade_index: u32) -> Option<Option<String>> {
    if stored.trade_index != trade_index {
        return None;
    }
    let take = stored.take_payout.as_ref()?;
    Some(match take {
        TakePayout::AskForInvoice => None,
        TakePayout::DefaultAddress | TakePayout::Address { .. } => stored
            .destinations
            .first()
            .filter(|d| d.is_lightning_address)
            .map(|d| d.destination.clone()),
    })
}

// ── Persistence ─────────────────────────────────────────────────────────────

/// Serializes the read-modify-write of every record: the dispatcher holds
/// the order's lock, but `send_invoice` and `take_order` write outside it.
fn write_lock() -> &'static tokio::sync::Mutex<()> {
    static LOCK: OnceLock<tokio::sync::Mutex<()>> = OnceLock::new();
    LOCK.get_or_init(|| tokio::sync::Mutex::new(()))
}

/// How many times each order's record was cleared in this process. A writer
/// that waited on the node reads it before sending and writes only if no
/// clear came in between: a maker keeps one trade key for every take of the
/// order, so a destination written after its step was cleared would read as
/// the next take's (PR #824 review). Changed only under [`write_lock`].
fn clear_epochs() -> &'static std::sync::Mutex<std::collections::HashMap<String, u64>> {
    static EPOCHS: OnceLock<std::sync::Mutex<std::collections::HashMap<String, u64>>> =
        OnceLock::new();
    EPOCHS.get_or_init(Default::default)
}

/// The clear epoch of `order_id`'s record now; see [`clear_epochs`].
pub(crate) fn clear_epoch(order_id: &str) -> u64 {
    clear_epochs()
        .lock()
        .map(|epochs| epochs.get(order_id).copied().unwrap_or(0))
        .unwrap_or(0)
}

fn bump_clear_epoch(order_id: &str) {
    if let Ok(mut epochs) = clear_epochs().lock() {
        *epochs.entry(order_id.to_string()).or_insert(0) += 1;
    }
}

/// The record behind a store read: `Err` when the store could not be read,
/// `Ok(None)` when there is no record or it does not decode. An undecodable
/// record is replaced by the next write; a failed read must not be, or the
/// write after it would drop every destination (PR #824 review).
fn parse_stored(
    order_id: &str,
    read: anyhow::Result<Option<String>>,
) -> anyhow::Result<Option<PayoutRoute>> {
    let Some(raw) = read? else {
        return Ok(None);
    };
    Ok(match serde_json::from_str(&raw) {
        Ok(route) => Some(route),
        Err(e) => {
            log::warn!("[payout] unreadable record for order={order_id}: {e}");
            None
        }
    })
}

async fn try_load(db: &impl Storage, order_id: &str) -> anyhow::Result<Option<PayoutRoute>> {
    let key = crate::db::settings_keys::payout_route(order_id);
    parse_stored(order_id, db.get_setting(&key).await)
}

/// [`try_load`] for a reader, to whom an unreadable store has no record.
async fn load(db: &impl Storage, order_id: &str) -> Option<PayoutRoute> {
    try_load(db, order_id).await.ok().flatten()
}

/// Load, change and store `order_id`'s record under the write lock. Returns
/// whether it was written.
async fn update(
    db: &impl Storage,
    order_id: &str,
    change: impl FnOnce(Option<PayoutRoute>) -> Option<PayoutRoute>,
) -> bool {
    update_unless_cleared(db, order_id, None, change).await
}

/// [`update`], refused when `since` is the clear epoch the caller read and
/// the record was cleared after it.
async fn update_unless_cleared(
    db: &impl Storage,
    order_id: &str,
    since: Option<u64>,
    change: impl FnOnce(Option<PayoutRoute>) -> Option<PayoutRoute>,
) -> bool {
    let _guard = write_lock().lock().await;
    if since.is_some_and(|epoch| epoch != clear_epoch(order_id)) {
        crate::api::logging::blog_info(
            "payout",
            format!(
                "record of order={} cleared while the node was asked: not written",
                crate::api::logging::short_id(order_id),
            ),
        );
        return false;
    }
    let stored = match try_load(db, order_id).await {
        Ok(stored) => stored,
        Err(e) => {
            crate::api::logging::blog_warn(
                "payout",
                format!(
                    "record not read for order={}, left as it is: {e}",
                    crate::api::logging::short_id(order_id),
                ),
            );
            return false;
        }
    };
    let Some(route) = change(stored) else {
        return false;
    };
    let value = match serde_json::to_string(&route) {
        Ok(value) => value,
        Err(e) => {
            log::warn!("[payout] record not encoded for order={order_id}: {e}");
            return false;
        }
    };
    let key = crate::db::settings_keys::payout_route(order_id);
    match db.set_setting(&key, &value).await {
        Ok(()) => true,
        Err(e) => {
            crate::api::logging::blog_warn(
                "payout",
                format!(
                    "record not persisted for order={}: {e}",
                    crate::api::logging::short_id(order_id),
                ),
            );
            false
        }
    }
}

/// Record what the take on `trade_index` asked for.
pub(crate) async fn record_take_in(
    db: &impl Storage,
    order_id: &str,
    trade_index: u32,
    take_payout: TakePayout,
    sent: Option<PayoutDestination>,
) -> bool {
    update(db, order_id, |stored| {
        with_take(stored, trade_index, take_payout, sent)
    })
    .await
}

/// Record a destination sent on `trade_index` when the clear epoch was
/// `since`: not written if the record was cleared meanwhile.
pub(crate) async fn record_destination_since_in(
    db: &impl Storage,
    order_id: &str,
    trade_index: u32,
    sent: PayoutDestination,
    since: u64,
) -> bool {
    update_unless_cleared(db, order_id, Some(since), |stored| {
        with_destination(stored, trade_index, sent)
    })
    .await
}

/// Record a destination sent on `trade_index`, whatever cleared it before.
#[cfg(test)]
pub(crate) async fn record_destination_in(
    db: &impl Storage,
    order_id: &str,
    trade_index: u32,
    sent: PayoutDestination,
) -> bool {
    update(db, order_id, |stored| {
        with_destination(stored, trade_index, sent)
    })
    .await
}

/// Apply a node's payout `news` about `trade_index`, dated `at`.
pub(crate) async fn record_news_in(
    db: &impl Storage,
    order_id: &str,
    trade_index: u32,
    news: PayoutNews,
    at: i64,
) -> bool {
    update(db, order_id, |stored| {
        with_news(stored, trade_index, news, at)
    })
    .await
}

/// Drop the record of the take on `trade_index`, when it is still that
/// take's: the node refused the take, so nothing was sent anywhere.
pub(crate) async fn forget_take_in(db: &impl Storage, order_id: &str, trade_index: u32) {
    let _guard = write_lock().lock().await;
    if load(db, order_id)
        .await
        .is_some_and(|route| route.trade_index == trade_index)
    {
        forget_unlocked(db, order_id).await;
    }
}

/// Drop `order_id`'s record whoever wrote it: the row it describes is gone.
/// Returns whether the store dropped it: a caller that must not go on with
/// the record still there (the maker's republish) counts it as a failure.
pub(crate) async fn forget_in(db: &impl Storage, order_id: &str) -> bool {
    let _guard = write_lock().lock().await;
    forget_unlocked(db, order_id).await
}

async fn forget_unlocked(db: &impl Storage, order_id: &str) -> bool {
    bump_clear_epoch(order_id);
    let key = crate::db::settings_keys::payout_route(order_id);
    match db.delete_setting(&key).await {
        Ok(()) => true,
        Err(e) => {
            crate::api::logging::blog_warn(
                "payout",
                format!(
                    "record not cleared for order={}: {e}",
                    crate::api::logging::short_id(order_id),
                ),
            );
            false
        }
    }
}

/// [`record_take_in`] on the app's store; rings the trade's doorbell when
/// written.
pub(crate) async fn record_take(
    order_id: &str,
    trade_index: u32,
    take_payout: TakePayout,
    sent: Option<PayoutDestination>,
) {
    let Some(db) = crate::db::app_db::db() else {
        return;
    };
    if record_take_in(db, order_id, trade_index, take_payout, sent).await {
        crate::api::trade_touch::touch_trade(order_id);
    }
}

/// [`record_destination_since_in`] on the app's store; rings the doorbell.
pub(crate) async fn record_destination_since(
    order_id: &str,
    trade_index: u32,
    sent: PayoutDestination,
    since: u64,
) {
    let Some(db) = crate::db::app_db::db() else {
        return;
    };
    if record_destination_since_in(db, order_id, trade_index, sent, since).await {
        crate::api::trade_touch::touch_trade(order_id);
    }
}

/// [`record_news_in`] on the app's store; rings the doorbell.
pub(crate) async fn record_news(order_id: &str, trade_index: u32, news: PayoutNews, at: i64) {
    let Some(db) = crate::db::app_db::db() else {
        return;
    };
    if record_news_in(db, order_id, trade_index, news, at).await {
        crate::api::trade_touch::touch_trade(order_id);
    }
}

/// Mark a destination the node refused; see [`with_rejection`]. A record
/// cleared meanwhile stays cleared: there is nothing to mark. Whether it
/// marked one.
pub(crate) async fn record_rejection(
    order_id: &str,
    trade_index: u32,
    destination: &str,
    submitted_at: i64,
    at: i64,
    reason: &str,
) -> bool {
    let Some(db) = crate::db::app_db::db() else {
        return false;
    };
    let changed = update(db, order_id, |stored| {
        with_rejection(stored, trade_index, destination, submitted_at, at, reason)
    })
    .await;
    if changed {
        crate::api::trade_touch::touch_trade(order_id);
    }
    changed
}

/// Mark the earlier destinations a node-acknowledged one replaced; see
/// [`with_acknowledgement`].
pub(crate) async fn record_acknowledgement(
    order_id: &str,
    trade_index: u32,
    destination: &str,
    submitted_at: i64,
) {
    let Some(db) = crate::db::app_db::db() else {
        return;
    };
    let changed = update(db, order_id, |stored| {
        with_acknowledgement(stored, trade_index, destination, submitted_at)
    })
    .await;
    if changed {
        crate::api::trade_touch::touch_trade(order_id);
    }
}

/// [`forget_take_in`] on the app's store.
pub(crate) async fn forget_take(order_id: &str, trade_index: u32) {
    if let Some(db) = crate::db::app_db::db() {
        forget_take_in(db, order_id, trade_index).await;
    }
}

/// The destinations of the trade `order_id`'s row is on now, oldest first.
pub(crate) async fn destinations(order_id: &str) -> Vec<PayoutDestination> {
    let Some(db) = crate::db::app_db::db() else {
        return Vec::new();
    };
    let row_index = db
        .get_trade_by_order_id(order_id)
        .await
        .ok()
        .flatten()
        .map(|trade| trade.trade_key_index);
    with_payout_amount(
        destinations_for(load(db, order_id).await, row_index),
        crate::api::invoice::payout_amount_of(order_id).await,
    )
}

/// What the take on `trade_index` sent, when this device recorded it: the
/// bond re-request repeats it instead of reading Settings again.
pub(crate) async fn take_address(order_id: &str, trade_index: u32) -> Option<Option<String>> {
    let db = crate::db::app_db::db()?;
    take_address_for(&load(db, order_id).await?, trade_index)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::api::invoice::test_vectors::COFFEE;

    const ADDRESS: &str = "alice@example.com";

    fn sent(input: &str, source: PayoutSource, at: i64) -> PayoutDestination {
        destination(input, source, None, at, None)
    }

    fn outcomes(route: &PayoutRoute) -> Vec<PayoutOutcome> {
        route.destinations.iter().map(|d| d.outcome).collect()
    }

    /// A route that starts with the default address sent at take.
    fn take_route(index: u32) -> PayoutRoute {
        with_take(
            None,
            index,
            TakePayout::DefaultAddress,
            Some(sent(ADDRESS, PayoutSource::DefaultLightningAddress, 100)),
        )
        .unwrap()
    }

    #[test]
    fn an_address_is_recorded_as_one_without_a_hash() {
        let d = destination(
            " Alice@Example.com ",
            PayoutSource::Entered,
            None,
            5,
            Some(311),
        );

        assert_eq!(d.destination, "Alice@Example.com");
        assert!(d.is_lightning_address);
        assert_eq!(d.payment_hash, None);
        assert_eq!(d.amount_sats, Some(311));
        assert_eq!(d.outcome, PayoutOutcome::Submitted);
    }

    #[test]
    fn an_invoice_is_recorded_with_its_hash_and_amount() {
        let d = destination(
            &format!("lightning:{COFFEE}"),
            PayoutSource::NwcWallet,
            Some("Alby".into()),
            5,
            Some(1),
        );

        assert!(!d.is_lightning_address);
        assert_eq!(d.destination, COFFEE);
        assert_eq!(
            d.payment_hash.as_deref(),
            Some("0001020304050607080900010203040506070809000102030405060708090102")
        );
        // The invoice's own amount, not the hint.
        assert_eq!(d.amount_sats, Some(250_000));
        assert_eq!(d.wallet_name.as_deref(), Some("Alby"));
    }

    #[test]
    fn a_blank_wallet_name_is_no_name() {
        let d = destination(COFFEE, PayoutSource::NwcWallet, Some("  ".into()), 5, None);
        assert_eq!(d.wallet_name, None);
    }

    #[test]
    fn a_later_take_replaces_the_record_and_an_earlier_one_cannot() {
        let route = take_route(7);

        let retake = with_take(Some(route.clone()), 8, TakePayout::AskForInvoice, None).unwrap();
        assert_eq!(retake.trade_index, 8);
        assert!(retake.destinations.is_empty());

        assert_eq!(
            with_take(Some(retake), 7, TakePayout::DefaultAddress, None),
            None
        );
    }

    #[test]
    fn destinations_accumulate_within_one_trade() {
        let route = with_destination(
            Some(take_route(7)),
            7,
            sent(COFFEE, PayoutSource::NwcWallet, 200),
        )
        .unwrap();

        assert_eq!(route.destinations.len(), 2);
        assert_eq!(route.take_payout, Some(TakePayout::DefaultAddress));
    }

    #[test]
    fn a_destination_for_an_older_key_is_dropped() {
        assert_eq!(
            with_destination(
                Some(take_route(7)),
                6,
                sent(COFFEE, PayoutSource::Entered, 9)
            ),
            None
        );
    }

    #[test]
    fn a_failed_address_then_a_paid_invoice() {
        // The staging trade behind #823: the default address fails three
        // times, the NWC wallet's invoice is paid.
        let route = take_route(7);
        let route = with_news(
            Some(route),
            7,
            PayoutNews::Retrying { attempts: Some(3), reason: None },
            110,
        )
        .unwrap();
        let route = with_news(Some(route), 7, PayoutNews::Failed, 220).unwrap();
        let route =
            with_destination(Some(route), 7, sent(COFFEE, PayoutSource::NwcWallet, 221)).unwrap();
        let route = with_news(Some(route), 7, PayoutNews::Paid { amount_sats: None }, 280).unwrap();

        assert_eq!(
            outcomes(&route),
            [PayoutOutcome::Failed, PayoutOutcome::Paid]
        );
        assert_eq!(route.destinations[0].attempts, Some(3));
        assert_eq!(route.destinations[0].outcome_at, Some(220));
        assert_eq!(route.destinations[1].outcome_at, Some(280));
    }

    /// The reason of a failure is kept with the destination that failed, once
    /// the node gives up on it too, and never passes to the next one (#1001).
    #[test]
    fn a_failure_reason_stays_with_its_destination() {
        let retrying = PayoutNews::Retrying {
            attempts: Some(3),
            reason: Some(PayoutFailureReason::PayeeUnreachable),
        };
        let route = with_news(Some(take_route(7)), 7, retrying, 110).unwrap();
        let route = with_news(Some(route), 7, PayoutNews::Failed, 220).unwrap();
        let route =
            with_destination(Some(route), 7, sent(COFFEE, PayoutSource::NwcWallet, 221)).unwrap();

        assert_eq!(
            route.destinations[0].failure_reason,
            Some(PayoutFailureReason::PayeeUnreachable)
        );
        assert_eq!(route.destinations[1].failure_reason, None);
    }

    /// The reason is read back from the store as written, and a record stored
    /// before #1001, without the field, still reads.
    #[test]
    fn a_failure_reason_survives_the_store() {
        for reason in [
            PayoutFailureReason::PayeeUnreachable,
            PayoutFailureReason::NoRoute,
        ] {
            let news = PayoutNews::Retrying {
                attempts: Some(3),
                reason: Some(reason),
            };
            let route = with_news(Some(take_route(7)), 7, news, 110).unwrap();
            let mut stored = serde_json::to_value(&route).unwrap();
            let read: PayoutRoute = serde_json::from_value(stored.clone()).unwrap();
            assert_eq!(read, route);

            stored["destinations"][0]
                .as_object_mut()
                .unwrap()
                .remove("failure_reason")
                .expect("the field is stored");
            let old: PayoutRoute = serde_json::from_value(stored).unwrap();
            assert_eq!(old.destinations[0].failure_reason, None);
            assert_eq!(old.destinations[0].outcome, PayoutOutcome::Retrying);
        }
    }

    #[test]
    fn a_settled_destination_is_never_marked_again() {
        let route = with_news(
            Some(take_route(7)),
            7,
            PayoutNews::Paid {
                amount_sats: Some(311),
            },
            300,
        )
        .unwrap();
        assert_eq!(route.destinations[0].amount_sats, Some(311));

        // A replay of any earlier news finds nothing open.
        for news in [
            PayoutNews::Retrying { attempts: Some(3), reason: None },
            PayoutNews::Failed,
            PayoutNews::Paid { amount_sats: None },
        ] {
            assert_eq!(with_news(Some(route.clone()), 7, news, 100), None);
        }
    }

    #[test]
    fn the_retry_notice_only_opens_a_retry_once() {
        let route = with_news(
            Some(take_route(7)),
            7,
            PayoutNews::Retrying { attempts: Some(3), reason: None },
            110,
        )
        .unwrap();

        assert_eq!(
            with_news(
                Some(route),
                7,
                PayoutNews::Retrying { attempts: Some(5), reason: None },
                120
            ),
            None
        );
    }

    #[test]
    fn news_for_another_trade_key_changes_nothing() {
        assert_eq!(
            with_news(Some(take_route(7)), 8, PayoutNews::Failed, 9),
            None
        );
        assert_eq!(with_news(None, 7, PayoutNews::Failed, 9), None);
    }

    #[test]
    fn a_rejected_destination_is_not_the_one_marked() {
        let mut refused = sent(COFFEE, PayoutSource::Entered, 150);
        refused.outcome = PayoutOutcome::Rejected;
        let route = with_destination(Some(take_route(7)), 7, refused).unwrap();

        let route = with_news(Some(route), 7, PayoutNews::Paid { amount_sats: None }, 300).unwrap();

        assert_eq!(
            outcomes(&route),
            [PayoutOutcome::Paid, PayoutOutcome::Rejected]
        );
    }

    #[test]
    fn a_refusal_marks_only_the_destination_just_sent() {
        let invoice = sent(COFFEE, PayoutSource::Entered, 150);
        let route = with_destination(Some(take_route(7)), 7, invoice.clone()).unwrap();

        const WHY: &str = "InvalidInvoice";
        let refused = with_rejection(Some(route.clone()), 7, COFFEE, 150, 151, WHY).unwrap();
        assert_eq!(outcomes(&refused), [PayoutOutcome::Submitted, PayoutOutcome::Rejected]);
        assert_eq!(refused.destinations[1].outcome_at, Some(151));
        assert_eq!(refused.destinations[1].rejection.as_deref(), Some(WHY));
        assert_eq!(refused.destinations[0].rejection, None, "only the refused one says why");

        // Not another destination, not another key, not one already paid.
        assert_eq!(with_rejection(Some(route.clone()), 7, COFFEE, 149, 151, WHY), None);
        assert_eq!(with_rejection(Some(route.clone()), 8, COFFEE, 150, 151, WHY), None);
        let alone = with_destination(Some(take_route(9)), 9, invoice).unwrap();
        let alone = with_rejection(Some(alone), 9, ADDRESS, 100, 120, WHY).unwrap();
        let paid = with_news(Some(alone), 9, PayoutNews::Paid { amount_sats: None }, 160).unwrap();
        assert_eq!(outcomes(&paid), [PayoutOutcome::Rejected, PayoutOutcome::Paid]);
        assert_eq!(with_rejection(Some(paid), 9, COFFEE, 150, 170, WHY), None);
        // A cleared record is not brought back.
        assert_eq!(with_rejection(None, 7, COFFEE, 150, 151, WHY), None);
    }

    /// The refusal is filed twice, by the dispatcher and by the caller it
    /// woke. Between the two the same destination can be sent again in the
    /// same second: the second filing finds the one it refused, newest of
    /// that key, already settled, and marks no older one (PR #942 review).
    #[test]
    fn a_second_filing_of_a_refusal_marks_no_older_twin() {
        let first = sent(COFFEE, PayoutSource::Entered, 150);
        let route = with_destination(Some(take_route(7)), 7, first.clone()).unwrap();
        let route = with_destination(Some(route), 7, first).unwrap();
        const WHY: &str = "InvalidInvoice";
        let refused = with_rejection(Some(route), 7, COFFEE, 150, 151, WHY).unwrap();
        assert_eq!(
            outcomes(&refused),
            [PayoutOutcome::Submitted, PayoutOutcome::Submitted, PayoutOutcome::Rejected]
        );

        assert_eq!(with_rejection(Some(refused), 7, COFFEE, 150, 152, WHY), None);
    }

    /// A payment filed while two destinations were open leaves both in doubt.
    /// The node's refusal of one, filed after it from another task, says the
    /// other is the one paid (PR #942 review).
    #[test]
    fn a_refusal_filed_after_the_payment_names_the_paid_one() {
        let route = with_destination(
            Some(take_route(7)),
            7,
            sent(COFFEE, PayoutSource::Entered, 150),
        )
        .unwrap();
        let paid = with_news(Some(route), 7, PayoutNews::Paid { amount_sats: None }, 400).unwrap();
        assert_eq!(outcomes(&paid), [PayoutOutcome::MaybePaid, PayoutOutcome::MaybePaid]);

        let route = with_rejection(Some(paid), 7, COFFEE, 150, 410, "NotAllowedByStatus").unwrap();

        assert_eq!(outcomes(&route), [PayoutOutcome::Paid, PayoutOutcome::Rejected]);
        assert_eq!(route.destinations[1].rejection.as_deref(), Some("NotAllowedByStatus"));
    }

    /// A record stored before #941 carries no refusal reason: it still reads,
    /// as no reason.
    #[test]
    fn a_destination_stored_without_a_refusal_reason_still_reads() {
        let mut stored = serde_json::to_value(sent(COFFEE, PayoutSource::Entered, 150)).unwrap();
        stored.as_object_mut().unwrap().remove("rejection");

        let read: PayoutDestination = serde_json::from_value(stored).unwrap();
        assert_eq!(read, sent(COFFEE, PayoutSource::Entered, 150));
        assert_eq!(read.rejection, None);
    }

    /// A submission timed out and the buyer sent another (PR #824 review).
    #[test]
    fn an_acknowledged_resubmission_replaces_the_one_left_open() {
        let first = sent(COFFEE, PayoutSource::Entered, 150);
        let second = sent("bob@example.org", PayoutSource::Entered, 300);
        let route = with_destination(Some(take_route(7)), 7, first).unwrap();
        let route = with_destination(Some(route), 7, second).unwrap();

        let route = with_acknowledgement(Some(route), 7, "bob@example.org", 300).unwrap();
        assert_eq!(
            outcomes(&route),
            [PayoutOutcome::Replaced, PayoutOutcome::Replaced, PayoutOutcome::Submitted]
        );
        // Now only one is open: the payment is that one's.
        let route = with_news(Some(route), 7, PayoutNews::Paid { amount_sats: None }, 400).unwrap();
        assert_eq!(route.destinations[2].outcome, PayoutOutcome::Paid);
        // The first submission's acknowledgement, late: nothing open before it.
        assert_eq!(with_acknowledgement(Some(take_route(7)), 7, ADDRESS, 100), None);
    }

    #[test]
    fn a_payment_with_two_open_destinations_is_not_guessed() {
        let route = with_destination(
            Some(take_route(7)),
            7,
            sent(COFFEE, PayoutSource::Entered, 150),
        )
        .unwrap();

        let paid = with_news(Some(route.clone()), 7, PayoutNews::Paid { amount_sats: Some(9) }, 400)
            .unwrap();
        assert_eq!(outcomes(&paid), [PayoutOutcome::MaybePaid, PayoutOutcome::MaybePaid]);

        // A failure is about whichever it had: none of them is paid.
        let failed = with_news(Some(route), 7, PayoutNews::Failed, 400).unwrap();
        assert_eq!(outcomes(&failed), [PayoutOutcome::Failed, PayoutOutcome::Failed]);
    }

    /// The payment can be filed before the acknowledgement that came ahead
    /// of it: they are written from separate tasks (PR #824 review).
    #[test]
    fn an_acknowledgement_filed_after_the_payment_still_names_the_paid_one() {
        let route = with_destination(
            Some(take_route(7)),
            7,
            sent(COFFEE, PayoutSource::Entered, 150),
        )
        .unwrap();
        let paid = with_news(Some(route), 7, PayoutNews::Paid { amount_sats: None }, 400).unwrap();
        assert_eq!(
            outcomes(&paid),
            [PayoutOutcome::MaybePaid, PayoutOutcome::MaybePaid]
        );

        let route = with_acknowledgement(Some(paid), 7, COFFEE, 150).unwrap();

        assert_eq!(
            outcomes(&route),
            [PayoutOutcome::Replaced, PayoutOutcome::Paid]
        );
        assert_eq!(route.destinations[0].outcome_at, Some(150));
        assert_eq!(route.destinations[1].outcome_at, Some(400));
    }

    /// A later submission was still open at the payment, and the node never
    /// said whether it took it: the acknowledged one stays in doubt.
    #[test]
    fn a_late_acknowledgement_does_not_settle_a_later_doubt() {
        let route = with_destination(
            Some(take_route(7)),
            7,
            sent(COFFEE, PayoutSource::Entered, 150),
        )
        .unwrap();
        let route = with_destination(
            Some(route),
            7,
            sent("bob@example.org", PayoutSource::Entered, 300),
        )
        .unwrap();
        let paid = with_news(Some(route), 7, PayoutNews::Paid { amount_sats: None }, 400).unwrap();

        let route = with_acknowledgement(Some(paid), 7, COFFEE, 150).unwrap();

        assert_eq!(
            outcomes(&route),
            [PayoutOutcome::Replaced, PayoutOutcome::MaybePaid, PayoutOutcome::MaybePaid]
        );
    }

    #[test]
    fn an_address_shows_the_payout_amount_once_it_is_known() {
        let route = take_route(7);
        assert_eq!(route.destinations[0].amount_sats, None);

        let shown = with_payout_amount(route.destinations.clone(), Some(1_677));
        assert_eq!(shown[0].amount_sats, Some(1_677));
        // An invoice's own amount stands.
        let invoice = vec![sent(COFFEE, PayoutSource::Entered, 1)];
        assert_eq!(with_payout_amount(invoice, Some(1))[0].amount_sats, Some(250_000));
        assert_eq!(with_payout_amount(route.destinations, None)[0].amount_sats, None);
    }

    #[test]
    fn destinations_show_only_for_the_row_they_belong_to() {
        let route = take_route(7);

        assert_eq!(destinations_for(Some(route.clone()), Some(7)).len(), 1);
        assert_eq!(destinations_for(Some(route.clone()), None).len(), 1);
        assert!(destinations_for(Some(route), Some(8)).is_empty());
        assert!(destinations_for(None, Some(7)).is_empty());
    }

    #[test]
    fn the_take_address_is_what_the_take_sent() {
        assert_eq!(
            take_address_for(&take_route(7), 7),
            Some(Some(ADDRESS.to_string()))
        );
        assert_eq!(take_address_for(&take_route(7), 8), None);

        let asked = with_take(None, 7, TakePayout::AskForInvoice, None).unwrap();
        assert_eq!(take_address_for(&asked, 7), Some(None));

        // A maker's record never started at a take.
        let maker = with_destination(None, 7, sent(COFFEE, PayoutSource::Entered, 1)).unwrap();
        assert_eq!(take_address_for(&maker, 7), None);
    }

    #[test]
    fn a_failed_read_is_not_an_empty_record() {
        // The store could not answer: the update must stop, not start over.
        assert!(parse_stored("order-1", Err(anyhow::anyhow!("database is locked"))).is_err());
        // No record, or one that does not decode: a new one may be written.
        assert_eq!(parse_stored("order-1", Ok(None)).unwrap(), None);
        assert_eq!(parse_stored("order-1", Ok(Some("{not json".into()))).unwrap(), None);
        let stored = serde_json::to_string(&take_route(7)).unwrap();
        assert_eq!(parse_stored("order-1", Ok(Some(stored))).unwrap(), Some(take_route(7)));
    }

    #[test]
    fn a_fraction_of_a_sat_is_no_amount() {
        use crate::api::invoice::whole_sats;
        assert_eq!(whole_sats(Some(1_677_000)), Some(1_677));
        assert_eq!(whole_sats(Some(1_500)), None);
        assert_eq!(whole_sats(None), None);
    }

    async fn temp_db() -> crate::db::sqlite::SqliteStorage {
        use std::sync::atomic::{AtomicU32, Ordering};
        static COUNTER: AtomicU32 = AtomicU32::new(0);
        let n = COUNTER.fetch_add(1, Ordering::Relaxed);
        let path =
            std::env::temp_dir().join(format!("mostro_payout_route_{}_{n}.db", std::process::id()));
        let _ = std::fs::remove_file(&path);
        crate::db::sqlite::SqliteStorage::open(path.to_str().unwrap())
            .await
            .unwrap()
    }

    #[tokio::test]
    async fn the_record_survives_a_restart_of_the_store() {
        let db = temp_db().await;
        let address = sent(ADDRESS, PayoutSource::DefaultLightningAddress, 100);
        assert!(record_take_in(&db, "order-1", 7, TakePayout::DefaultAddress, Some(address)).await);
        assert!(
            record_news_in(&db, "order-1", 7, PayoutNews::Failed, 200).await,
            "the address failed"
        );
        assert!(
            record_destination_in(
                &db,
                "order-1",
                7,
                sent(COFFEE, PayoutSource::NwcWallet, 201)
            )
            .await
        );
        // Nothing open is left to retry.
        assert!(
            !record_news_in(
                &db,
                "order-1",
                8,
                PayoutNews::Paid { amount_sats: None },
                300
            )
            .await,
            "another trade key's news"
        );

        let stored = load(&db, "order-1").await.unwrap();
        assert_eq!(
            outcomes(&stored),
            [PayoutOutcome::Failed, PayoutOutcome::Submitted]
        );
        assert_eq!(stored.destinations[1].source, PayoutSource::NwcWallet);
    }

    /// A maker submits an invoice; while the node is asked, the order goes
    /// back to the book and the record is cleared. The late write must not
    /// bring it back for the next take on the same key (PR #824 review).
    #[tokio::test]
    async fn a_destination_sent_before_a_clear_is_not_written_after_it() {
        let db = temp_db().await;
        let order = "order-maker";
        record_destination_in(&db, order, 4, sent(ADDRESS, PayoutSource::Entered, 1)).await;

        let since = clear_epoch(order);
        forget_in(&db, order).await;
        let late = sent(COFFEE, PayoutSource::Entered, 2);
        assert!(!record_destination_since_in(&db, order, 4, late.clone(), since).await);
        assert!(load(&db, order).await.is_none());

        // Without a clear in between, it is written as usual.
        let since = clear_epoch(order);
        assert!(record_destination_since_in(&db, order, 4, late, since).await);
        assert_eq!(load(&db, order).await.unwrap().destinations.len(), 1);
    }

    #[tokio::test]
    async fn a_refused_take_forgets_only_its_own_record() {
        let db = temp_db().await;
        record_take_in(&db, "order-2", 9, TakePayout::AskForInvoice, None).await;

        forget_take_in(&db, "order-2", 8).await;
        assert!(
            load(&db, "order-2").await.is_some(),
            "another take's refusal"
        );

        forget_take_in(&db, "order-2", 9).await;
        assert!(load(&db, "order-2").await.is_none());
    }

    #[tokio::test]
    async fn an_unreadable_record_is_treated_as_none() {
        let db = temp_db().await;
        db.set_setting(
            &crate::db::settings_keys::payout_route("order-3"),
            "{not json",
        )
        .await
        .unwrap();

        assert!(load(&db, "order-3").await.is_none());
        // And the next write replaces it.
        assert!(
            record_destination_in(&db, "order-3", 1, sent(COFFEE, PayoutSource::Entered, 1)).await
        );
        assert_eq!(load(&db, "order-3").await.unwrap().destinations.len(), 1);
    }
    // ── Payout proof (#978) ─────────────────────────────────────────────────

    use crate::mostro::payout_proof::tests::signed_invoice;
    use crate::mostro::payout_proof::{verify, VerifiedProof};

    /// An invoice for the preimage `[byte; 32]`, and the node's proof that it
    /// paid it `sats`.
    fn invoice_and_proof(byte: u8, sats: u64) -> (String, VerifiedProof) {
        let invoice = signed_invoice([byte; 32], Some(sats));
        let proof = verify(&mostro_core::message::PayoutProof {
            payment_request: invoice.clone(),
            preimage: hex::encode([byte; 32]),
            amount: sats as i64,
        })
        .unwrap();
        (invoice, proof)
    }

    fn proven(route: Option<PayoutRoute>, proof: &VerifiedProof, at: i64) -> PayoutRoute {
        with_news(route, 7, proven_news(proof), at).unwrap()
    }

    fn proven_news(proof: &VerifiedProof) -> PayoutNews {
        PayoutNews::Proven {
            proof: proof.clone(),
            may_start: true,
        }
    }

    fn verified(route: &PayoutRoute) -> Vec<bool> {
        route.destinations.iter().map(|d| d.verified).collect()
    }

    fn with_invoices(mut route: PayoutRoute, invoices: &[(&str, i64)]) -> PayoutRoute {
        for (input, at) in invoices {
            route =
                with_destination(Some(route), 7, sent(input, PayoutSource::Entered, *at)).unwrap();
        }
        route
    }

    #[test]
    fn the_proof_marks_the_destination_with_its_hash_and_no_other() {
        let (paid, proof) = invoice_and_proof(0x02, 1_000);
        let earlier = signed_invoice([0x01; 32], Some(1_000));
        let route = with_invoices(take_route(7), &[(&earlier, 200), (&paid, 300)]);

        let route = proven(Some(route), &proof, 400);

        assert_eq!(
            outcomes(&route),
            [
                PayoutOutcome::Replaced,
                PayoutOutcome::Replaced,
                PayoutOutcome::Paid
            ]
        );
        assert_eq!(verified(&route), [false, false, true]);
        let d = &route.destinations[2];
        assert_eq!(d.destination, paid);
        assert_eq!(
            d.preimage.as_deref(),
            Some(hex::encode([0x02; 32]).as_str())
        );
        assert_eq!(d.amount_sats, Some(1_000));
        assert_eq!(d.outcome_at, Some(400));
    }

    /// What the messages without a proof concluded gives way: the invoice
    /// this device sent was paid.
    #[test]
    fn the_proof_wins_over_any_earlier_mark() {
        for (earlier, reason) in [
            (PayoutOutcome::Failed, None),
            (PayoutOutcome::Rejected, Some("InvalidInvoice")),
            (PayoutOutcome::Replaced, None),
            (PayoutOutcome::MaybePaid, None),
            (PayoutOutcome::ProofRefused, None),
        ] {
            let (invoice, proof) = invoice_and_proof(0x03, 2_000);
            let mut route =
                with_destination(None, 7, sent(&invoice, PayoutSource::Entered, 100)).unwrap();
            route.destinations[0].outcome = earlier;
            route.destinations[0].rejection = reason.map(str::to_string);

            let route = proven(Some(route), &proof, 300);

            assert_eq!(outcomes(&route), [PayoutOutcome::Paid], "{earlier:?}");
            assert_eq!(verified(&route), [true], "{earlier:?}");
            assert_eq!(route.destinations[0].rejection, None, "{earlier:?}");
        }
    }

    /// An invoice this device has no record of is the node's word: whoever
    /// signed it holds its preimage. It is listed apart, and what the public
    /// `success` marked stays as it was.
    #[test]
    fn an_invoice_not_recorded_here_is_the_nodes_word() {
        let (paid, proof) = invoice_and_proof(0x05, 1_000);
        let guessed = signed_invoice([0x04; 32], Some(1_000));
        let route = with_destination(None, 7, sent(&guessed, PayoutSource::Entered, 100)).unwrap();
        let route = with_news(Some(route), 7, PayoutNews::Paid { amount_sats: None }, 200).unwrap();

        let route = proven(Some(route), &proof, 300);

        assert_eq!(outcomes(&route), [PayoutOutcome::Paid, PayoutOutcome::Paid]);
        assert_eq!(verified(&route), [false, false]);
        let d = &route.destinations[1];
        assert_eq!(d.destination, paid);
        assert_eq!(d.source, PayoutSource::NotRecordedHere);
        assert_eq!(d.payment_hash.as_deref(), Some(proof.payment_hash.as_str()));
        assert_eq!(d.preimage.as_deref(), Some(proof.preimage.as_str()));
        assert_eq!(d.submitted_at, 300);
        assert_eq!(
            with_news(Some(route), 7, proven_news(&proof), 310),
            None,
            "the same proof again lists nothing twice"
        );
    }

    /// The trade behind #978: the first payout failed, the buyer sent many
    /// invoices, and the node paid one this device did not record while the
    /// one before it was still open. Nothing reads as paid for certain.
    #[test]
    fn many_invoices_and_the_paid_one_missing_from_the_record() {
        let mut route = take_route(7);
        route = with_news(Some(route), 7, PayoutNews::Failed, 150).unwrap();
        for n in 1..=15u8 {
            let input = signed_invoice([n; 32], None);
            route = with_destination(
                Some(route),
                7,
                sent(&input, PayoutSource::Entered, 200 + i64::from(n)),
            )
            .unwrap();
            if n < 15 {
                route = with_news(Some(route), 7, PayoutNews::Failed, 300 + i64::from(n)).unwrap();
            }
        }
        // The 16th went out, but not from here; the public `success` lands
        // first and marks the 15th.
        route = with_news(Some(route), 7, PayoutNews::Paid { amount_sats: None }, 500).unwrap();

        let (paid, proof) = invoice_and_proof(16, 98_500);
        let route = proven(Some(route), &proof, 510);

        assert_eq!(route.destinations.len(), 17);
        assert!(route.destinations.iter().all(|d| !d.verified));
        let lead = route.destinations.last().unwrap();
        assert_eq!(
            (lead.destination.as_str(), lead.source, lead.amount_sats),
            (paid.as_str(), PayoutSource::NotRecordedHere, Some(98_500))
        );
    }

    /// Nothing on this device ties the invoice to an address: it may come
    /// from the address's server or from another device that replaced it.
    /// The address is left to the other messages, which can still settle it
    /// (a newest-first replay files the proof before them).
    #[test]
    fn an_address_is_not_guessed_from_its_position() {
        let (_, proof) = invoice_and_proof(0x06, 311);

        let route = proven(Some(take_route(7)), &proof, 300);

        assert_eq!(
            outcomes(&route),
            [PayoutOutcome::Submitted, PayoutOutcome::Paid]
        );
        assert_eq!(verified(&route), [false, false]);
        assert_eq!(route.destinations[0].payment_hash, None);
        assert_eq!(route.destinations[1].source, PayoutSource::NotRecordedHere);
        // The older `add-invoice` that gave up on the address still applies.
        let route = with_news(Some(route), 7, PayoutNews::Failed, 200).unwrap();
        assert_eq!(route.destinations[0].outcome, PayoutOutcome::Failed);
    }

    #[test]
    fn two_open_addresses_stay_as_they_were() {
        let (_, proof) = invoice_and_proof(0x07, 311);
        let route = with_destination(
            Some(take_route(7)),
            7,
            sent("bob@example.com", PayoutSource::Entered, 200),
        )
        .unwrap();

        let route = proven(Some(route), &proof, 300);

        assert_eq!(
            outcomes(&route),
            [
                PayoutOutcome::Submitted,
                PayoutOutcome::Submitted,
                PayoutOutcome::Paid
            ]
        );
        assert_eq!(verified(&route), [false, false, false]);
    }

    /// A trade restored here has no record: the proof starts one, but only
    /// for a trade whose row is there; a stray replay leaves no record
    /// behind.
    #[test]
    fn a_proof_without_a_record_starts_one_for_a_trade_with_a_row() {
        let (paid, proof) = invoice_and_proof(0x08, 1_000);

        let route = proven(None, &proof, 300);

        assert_eq!(route.trade_index, 7);
        assert_eq!(route.take_payout, None);
        assert_eq!(outcomes(&route), [PayoutOutcome::Paid]);
        assert_eq!(route.destinations[0].destination, paid);
        assert_eq!(route.destinations[0].source, PayoutSource::NotRecordedHere);
        let no_row = PayoutNews::Proven {
            proof,
            may_start: false,
        };
        assert_eq!(with_news(None, 7, no_row.clone(), 300), None);
        assert_eq!(with_news(Some(take_route(6)), 7, no_row, 300), None);
    }

    #[test]
    fn a_proof_for_another_take_follows_the_trade_key() {
        let (_, proof) = invoice_and_proof(0x09, 1_000);
        // An earlier take's record gives way to this one's.
        let route = proven(Some(take_route(6)), &proof, 300);
        assert_eq!((route.trade_index, route.destinations.len()), (7, 1));
        // A later take's stands.
        assert_eq!(
            with_news(Some(take_route(8)), 7, proven_news(&proof), 300),
            None
        );
    }

    /// Once proven, a replay of the proof or of any message without one,
    /// an acknowledgement, and a later take's news, change nothing.
    #[test]
    fn a_proven_record_is_settled_for_good() {
        let (invoice, proof) = invoice_and_proof(0x0a, 1_000);
        let route = with_destination(None, 7, sent(&invoice, PayoutSource::Entered, 100)).unwrap();
        let route = proven(Some(route), &proof, 300);
        // A destination sent after the trade completed (the node refuses it).
        let late = signed_invoice([0x0b; 32], None);
        let route =
            with_destination(Some(route), 7, sent(&late, PayoutSource::Entered, 400)).unwrap();

        let (_, other) = invoice_and_proof(0x0c, 1_000);
        for news in [
            proven_news(&proof),
            proven_news(&other),
            PayoutNews::ProofRefused,
            PayoutNews::Retrying { attempts: Some(3), reason: None },
            PayoutNews::Failed,
            PayoutNews::Paid { amount_sats: None },
        ] {
            assert_eq!(
                with_news(Some(route.clone()), 7, news.clone(), 500),
                None,
                "{news:?}"
            );
        }
        assert_eq!(
            with_acknowledgement(Some(route.clone()), 7, &late, 400),
            None
        );
        assert_eq!(
            outcomes(&route),
            [PayoutOutcome::Paid, PayoutOutcome::Submitted]
        );
    }

    /// The same invoice sent twice: the newest still a candidate is the one
    /// the proof settles, as an acknowledgement and a refusal would.
    #[test]
    fn twin_sends_resolve_to_the_newest_candidate() {
        let (invoice, proof) = invoice_and_proof(0x0e, 1_000);
        let route = with_invoices(take_route(7), &[(&invoice, 200), (&invoice, 300)]);
        let acknowledged = with_acknowledgement(Some(route.clone()), 7, &invoice, 300).unwrap();

        let paid = proven(Some(acknowledged), &proof, 400);

        assert_eq!(
            outcomes(&paid),
            [
                PayoutOutcome::Replaced,
                PayoutOutcome::Replaced,
                PayoutOutcome::Paid
            ]
        );
        assert_eq!(verified(&paid), [false, false, true]);

        // The second refused: the first is the one paid.
        let refused =
            with_rejection(Some(route), 7, &invoice, 300, 310, "InvalidInvoice").unwrap();

        let paid = proven(Some(refused), &proof, 400);

        assert_eq!(
            outcomes(&paid),
            [
                PayoutOutcome::Replaced,
                PayoutOutcome::Paid,
                PayoutOutcome::Rejected
            ]
        );
    }

    /// A candidate sent after the one paid was not replaced by an earlier
    /// one: it is `Unpaid`, and a refusal that was lost and filed late
    /// still names it.
    #[test]
    fn a_later_candidate_is_unpaid_and_can_still_be_refused() {
        let (paid, proof) = invoice_and_proof(0x0f, 1_000);
        let later = signed_invoice([0x10; 32], Some(1_000));
        let route = with_invoices(take_route(7), &[(&paid, 200), (&later, 300)]);

        let route = proven(Some(route), &proof, 400);

        assert_eq!(
            outcomes(&route),
            [
                PayoutOutcome::Replaced,
                PayoutOutcome::Paid,
                PayoutOutcome::Unpaid
            ]
        );
        let route =
            with_rejection(Some(route), 7, &later, 300, 410, "NotAllowedByStatus").unwrap();
        assert_eq!(route.destinations[2].outcome, PayoutOutcome::Rejected);
        assert_eq!(route.destinations[1].outcome, PayoutOutcome::Paid);
    }

    /// A proof that does not check out confirms nothing: what the public
    /// `success` marked paid no longer reads so, in either order.
    #[test]
    fn a_refused_proof_leaves_nothing_paid_in_either_order() {
        let invoice = signed_invoice([0x11; 32], Some(1_000));
        let route = with_destination(None, 7, sent(&invoice, PayoutSource::Entered, 100)).unwrap();
        let paid_news = PayoutNews::Paid { amount_sats: None };

        let success_first = with_news(Some(route.clone()), 7, paid_news.clone(), 200).unwrap();
        let success_first =
            with_news(Some(success_first), 7, PayoutNews::ProofRefused, 210).unwrap();
        let proof_first = with_news(Some(route), 7, PayoutNews::ProofRefused, 210).unwrap();
        let proof_first_then_success = with_news(Some(proof_first.clone()), 7, paid_news, 220);

        assert_eq!(outcomes(&success_first), [PayoutOutcome::ProofRefused]);
        assert_eq!(outcomes(&proof_first), [PayoutOutcome::ProofRefused]);
        assert_eq!(proof_first_then_success, None);
        assert_eq!(
            with_news(Some(proof_first), 7, PayoutNews::ProofRefused, 230),
            None,
            "a replay changes nothing"
        );
    }

    /// The proof can be filed while `send_invoice` is still recording the
    /// invoice it names: the send then takes the node's listing's place,
    /// verified, with how it was chosen.
    #[test]
    fn a_send_recorded_after_its_proof_takes_its_place() {
        let (invoice, proof) = invoice_and_proof(0x12, 1_000);
        let route = proven(Some(take_route(7)), &proof, 300);
        let from_wallet = destination(
            &invoice,
            PayoutSource::NwcWallet,
            Some("Alby".to_string()),
            290,
            None,
        );

        let route = with_destination(Some(route), 7, from_wallet).unwrap();

        assert_eq!(
            outcomes(&route),
            [PayoutOutcome::Replaced, PayoutOutcome::Paid]
        );
        let d = &route.destinations[1];
        assert_eq!(
            (d.source, d.wallet_name.as_deref(), d.verified),
            (PayoutSource::NwcWallet, Some("Alby"), true)
        );
        assert_eq!(d.preimage.as_deref(), Some(proof.preimage.as_str()));
        assert_eq!(d.outcome_at, Some(300));
    }

    #[test]
    fn a_destination_stored_before_the_proof_still_reads() {
        let stored = r#"{"destination":"alice@example.com","is_lightning_address":true,
            "source":"DefaultLightningAddress","wallet_name":null,"submitted_at":100,
            "amount_sats":null,"payment_hash":null,"outcome":"Submitted","outcome_at":null,
            "attempts":null,"rejection":null}"#;
        let d: PayoutDestination = serde_json::from_str(stored).unwrap();
        assert_eq!((d.preimage, d.verified), (None, false));
    }

    #[tokio::test]
    async fn a_proof_is_stored_with_the_record() {
        let db = temp_db().await;
        let (invoice, proof) = invoice_and_proof(0x0d, 1_000);
        record_destination_in(&db, "order-4", 7, sent(&invoice, PayoutSource::Entered, 100))
            .await;

        assert!(record_news_in(&db, "order-4", 7, proven_news(&proof), 300).await);
        assert!(
            !record_news_in(&db, "order-4", 7, proven_news(&proof), 310).await,
            "a replay writes nothing"
        );

        let stored = load(&db, "order-4").await.unwrap();
        assert_eq!(
            stored.destinations[0].preimage.as_deref(),
            Some(proof.preimage.as_str())
        );
        assert!(stored.destinations[0].verified);
    }
}
