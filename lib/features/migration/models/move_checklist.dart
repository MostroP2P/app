/// What the guided move off the old web address checks (#958), from the
/// core's `funds_at_risk` and the backup state.
library;

import 'package:mostro/src/rust/api/types.dart';

/// Reasons that come back on the new address: they live with the trade, and
/// the restore brings the trade back from the node — except in full privacy
/// mode, where the node cannot tie them to the identity, and they stay
/// behind too.
const _comesBack = {
  FundsAtRiskReason.tradeInProgress,
  FundsAtRiskReason.sellerEscrowLocked,
  FundsAtRiskReason.bondLocked,
  FundsAtRiskReason.bondInvoicePending,
};

/// Reasons that stay in this browser: a payout claim lives in its own store
/// that no restore refills, and the Cashu proofs live in this origin's
/// storage. Moving without them loses them.
const _staysBehind = {
  FundsAtRiskReason.payoutClaimOpen,
  FundsAtRiskReason.cashuWalletBalance,
};

class MoveChecklist {
  const MoveChecklist._({
    required this.unreadable,
    required this.tradesInProgress,
    required this.strandedItems,
    required this.backedUp,
    required this.strandedAcknowledged,
    required this.fullPrivacy,
    required this.tradesAcknowledged,
  });

  /// [risks] is null when the core could not be asked.
  factory MoveChecklist({
    required List<FundsAtRisk>? risks,
    required bool backedUp,
    required bool strandedAcknowledged,
    bool fullPrivacy = false,
    bool tradesAcknowledged = false,
  }) {
    final list = risks ?? const <FundsAtRisk>[];
    return MoveChecklist._(
      unreadable: risks == null,
      tradesInProgress:
          list
              .where((r) => _comesBack.contains(r.reason))
              .map((r) => r.orderId)
              .toSet()
              .length,
      strandedItems: list.where((r) => _staysBehind.contains(r.reason)).length,
      backedUp: backedUp,
      strandedAcknowledged: strandedAcknowledged,
      fullPrivacy: fullPrivacy,
      tradesAcknowledged: tradesAcknowledged,
    );
  }

  /// The check failed: neither the trades nor what stays behind are known.
  final bool unreadable;

  /// Unfinished trades. A warning only, unless [tradesStayBehind].
  final int tradesInProgress;

  /// Payout claims and ecash that do not move with the words.
  final int strandedItems;

  final bool backedUp;
  final bool strandedAcknowledged;

  /// Full privacy mode is on: a restore cannot bring its trades back, since
  /// they are not signed with the identity the words restore.
  final bool fullPrivacy;
  final bool tradesAcknowledged;

  /// Unfinished trades, or trades nobody could count, that the import will
  /// not bring back: they block until acknowledged.
  bool get tradesStayBehind =>
      fullPrivacy && (unreadable || tradesInProgress > 0);

  /// Something may be lost by moving: blocks until acknowledged. When the
  /// check failed, nobody knows, so it blocks too.
  bool get mayStrandFunds => unreadable || strandedItems > 0;

  /// The new address may be opened: the words are backed up, and whatever
  /// stays behind has been acknowledged.
  bool get canOpenNewAddress =>
      backedUp &&
      (!mayStrandFunds || strandedAcknowledged) &&
      (!tradesStayBehind || tradesAcknowledged);
}
