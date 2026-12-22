/// What the payout card and the add-invoice screen read from a trade's
/// payout destinations (#823), oldest first as Rust keeps them.
library;

import 'package:mostro/features/order/models/invoice_rules.dart'
    show normalizeInvoiceInput;
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/src/rust/api/types.dart'
    show
        OrderStatus,
        PayoutDestination,
        PayoutFailureReason,
        PayoutOutcome,
        PayoutSource;

/// Whether the node is paying the buyer, or has tried to: the seller
/// released (or a solver settled) the sats, or the record already holds
/// news of a payment. Before that a destination is only where the sats will
/// go, not one being paid (PR #824 review).
bool payoutHasStarted(OrderStatus? status, List<PayoutDestination> route) =>
    switch (status) {
      OrderStatus.settledHoldInvoice ||
      OrderStatus.success ||
      OrderStatus.settledByAdmin ||
      OrderStatus.completedByAdmin => true,
      _ => false,
    } ||
    route.any(
      (d) =>
          d.outcome == PayoutOutcome.retrying ||
          d.outcome == PayoutOutcome.failed ||
          d.outcome == PayoutOutcome.paid ||
          d.outcome == PayoutOutcome.maybePaid ||
          d.outcome == PayoutOutcome.unpaid ||
          d.outcome == PayoutOutcome.proofRefused,
    );

/// Whether [d] is an invoice the node's payout proof names that this device
/// has no record of sending (#978): the node's word, listed apart.
bool isNodeClaim(PayoutDestination d) =>
    d.source == PayoutSource.notRecordedHere;

/// The destination the card leads with: the one the payout proof shows was
/// paid, else one the node says it paid (a destination sent from here before
/// an invoice only the node names), else the latest one sent from here.
PayoutDestination? leadingDestination(List<PayoutDestination> route) {
  for (final d in route) {
    if (d.verified) return d;
  }
  final sent = route.where((d) => !isNodeClaim(d));
  for (final d in [...sent, ...route.where(isNodeClaim)]) {
    if (d.outcome == PayoutOutcome.paid) return d;
  }
  if (sent.isNotEmpty) return sent.last;
  return route.isEmpty ? null : route.last;
}

/// Every other destination sent from here, newest first: what was tried
/// before.
List<PayoutDestination> earlierDestinations(List<PayoutDestination> route) {
  final lead = leadingDestination(route);
  return [
    for (final d in route.reversed)
      if (!identical(d, lead) && !isNodeClaim(d)) d,
  ];
}

/// The invoices the node says it paid that this device never recorded,
/// other than the one the card leads with (#978).
List<PayoutDestination> nodeClaims(List<PayoutDestination> route) {
  final lead = leadingDestination(route);
  return [
    for (final d in route)
      if (!identical(d, lead) && isNodeClaim(d)) d,
  ];
}

/// The destination the node gave up on, while no other has been sent since:
/// the buyer is being asked for a new invoice because of it.
PayoutDestination? unreplacedFailure(List<PayoutDestination> route) {
  final sent = route.where((d) => !isNodeClaim(d));
  return sent.isNotEmpty && sent.last.outcome == PayoutOutcome.failed
      ? sent.last
      : null;
}

/// How a submission's destination was chosen: by the NWC wallet when it made
/// the invoice, the default address when the buyer sent that one unchanged,
/// and the buyer otherwise.
///
/// Both sides are compared as the invoice field holds them: Settings keeps
/// the address as typed, `lightning:` included, while the field pre-fills it
/// without (PR #824 review).
PayoutSource payoutSourceFor({
  required bool fromWallet,
  required String submitted,
  String? defaultAddress,
}) {
  if (fromWallet) return PayoutSource.nwcWallet;
  final saved = normalizeInvoiceInput(defaultAddress ?? '').toLowerCase();
  if (saved.isNotEmpty &&
      normalizeInvoiceInput(submitted).toLowerCase() == saved) {
    return PayoutSource.defaultLightningAddress;
  }
  return PayoutSource.entered;
}

/// The node's refusal of [submitted], the destination the add-invoice screen
/// sent and is still waiting on (#941): the newest destination in [route]
/// that is the same text, when the node refused it. Null while it is not
/// refused, or not recorded.
///
/// The newest, because the same invoice can be sent twice and only the last
/// submission is the one waited on. Compared as the field holds it and case
/// aside, like [payoutSourceFor]: an address may be stored lower-cased.
PayoutDestination? refusalOf(List<PayoutDestination> route, String submitted) {
  final sent = normalizeInvoiceInput(submitted).toLowerCase();
  if (sent.isEmpty) return null;
  for (final d in route.reversed) {
    if (normalizeInvoiceInput(d.destination).toLowerCase() != sent) continue;
    return d.outcome == PayoutOutcome.rejected ? d : null;
  }
  return null;
}

/// `lnbc16770n1p4…x55sqp378xg`: enough of an invoice to tell it from
/// another, never the whole string.
String shortInvoice(String invoice) =>
    invoice.length <= 24
        ? invoice
        : '${invoice.substring(0, 12)}…${invoice.substring(invoice.length - 8)}';

/// `00010203…08090102`, like an order id (DS-CMP-22) but over a hash.
String shortPaymentHash(String hash) =>
    hash.length <= 16
        ? hash
        : '${hash.substring(0, 8)}…${hash.substring(hash.length - 8)}';

/// Where a destination sends the sats, in words: the address itself, the
/// NWC wallet that made the invoice, or the shortened invoice.
String destinationLabel(AppLocalizations l10n, PayoutDestination d) {
  if (d.isLightningAddress) return d.destination;
  if (d.source == PayoutSource.nwcWallet) {
    final name = d.walletName;
    return name == null || name.trim().isEmpty
        ? l10n.payoutNwcWallet
        : l10n.payoutNwcWalletNamed(name);
  }
  return l10n.payoutInvoice(shortInvoice(d.destination));
}

/// The invoice [d] stands for when it is one the user can copy from the
/// destination row itself: entered by hand, or named by the node's proof.
/// Null for an address, and for the NWC wallet's invoice, whose row names the
/// wallet instead.
String? invoiceDestination(PayoutDestination d) =>
    d.isLightningAddress || d.source == PayoutSource.nwcWallet
        ? null
        : d.destination;

/// The invoice to show in its own row, where the destination row does not
/// already carry it: the one the NWC wallet generated. Null otherwise.
String? separateInvoice(PayoutDestination d) =>
    d.source == PayoutSource.nwcWallet ? d.destination : null;

/// Who chose the destination, in words.
String sourceLabel(AppLocalizations l10n, PayoutSource source) =>
    switch (source) {
      PayoutSource.defaultLightningAddress => l10n.payoutSourceDefaultAddress,
      PayoutSource.nwcWallet => l10n.payoutSourceNwcWallet,
      PayoutSource.entered => l10n.payoutSourceEntered,
      PayoutSource.notRecordedHere => l10n.payoutSourceNotRecordedHere,
    };

/// What became of a destination, in words.
String outcomeLabel(AppLocalizations l10n, PayoutDestination d) => switch (d
    .outcome) {
  PayoutOutcome.submitted => l10n.payoutOutcomeSubmitted,
  PayoutOutcome.retrying => l10n.payoutOutcomeRetrying,
  PayoutOutcome.failed =>
    d.attempts == null
        ? l10n.payoutOutcomeFailed
        : l10n.payoutOutcomeFailedAttempts(d.attempts!),
  PayoutOutcome.rejected => l10n.payoutOutcomeRejected,
  PayoutOutcome.replaced => l10n.payoutOutcomeReplaced,
  // Only a proof on an invoice sent from here makes it a fact (#978).
  PayoutOutcome.paid =>
    d.verified ? l10n.payoutOutcomePaidVerified : l10n.payoutOutcomePaid,
  PayoutOutcome.maybePaid => l10n.payoutOutcomeMaybePaid,
  PayoutOutcome.unpaid => l10n.payoutOutcomeUnpaid,
  PayoutOutcome.proofRefused => l10n.payoutOutcomeProofRefused,
};

/// Why the node's payment to [d] failed and what the buyer can do about it
/// (#1001). Null when the node gave no reason, and once it no longer retries:
/// the reason is the first failure's, which by then may not be the last one's.
String? retryingHint(AppLocalizations l10n, PayoutDestination d) =>
    d.outcome != PayoutOutcome.retrying
        ? null
        : switch (d.failureReason) {
          PayoutFailureReason.payeeUnreachable =>
            l10n.payoutRetryingWalletUnreachable,
          PayoutFailureReason.noRoute => l10n.payoutRetryingNoRoute,
          null => null,
        };

/// The machine word of an outcome for the `trade.payout` readout.
String outcomeMachineName(PayoutOutcome outcome) => switch (outcome) {
  PayoutOutcome.submitted => 'submitted',
  PayoutOutcome.retrying => 'retrying',
  PayoutOutcome.failed => 'failed',
  PayoutOutcome.rejected => 'rejected',
  PayoutOutcome.replaced => 'replaced',
  PayoutOutcome.paid => 'paid',
  PayoutOutcome.maybePaid => 'maybe-paid',
  PayoutOutcome.unpaid => 'unpaid',
  PayoutOutcome.proofRefused => 'proof-refused',
};
