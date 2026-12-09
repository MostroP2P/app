import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/features/migration/models/move_checklist.dart';
import 'package:mostro/src/rust/api/types.dart';

FundsAtRisk _risk(String order, FundsAtRiskReason reason) =>
    FundsAtRisk(orderId: order, reason: reason);

void main() {
  group('MoveChecklist', () {
    test('nothing held and backed up: the new address opens', () {
      final list = MoveChecklist(
        risks: const [],
        backedUp: true,
        strandedAcknowledged: false,
      );

      expect(list.tradesInProgress, 0);
      expect(list.mayStrandFunds, isFalse);
      expect(list.canOpenNewAddress, isTrue);
    });

    test('words not backed up: it never opens', () {
      final list = MoveChecklist(
        risks: const [],
        backedUp: false,
        strandedAcknowledged: true,
      );

      expect(list.canOpenNewAddress, isFalse);
    });

    test('trades in progress warn, once per trade, and do not block', () {
      final list = MoveChecklist(
        risks: [
          _risk('o1', FundsAtRiskReason.sellerEscrowLocked),
          _risk('o1', FundsAtRiskReason.bondLocked),
          _risk('o2', FundsAtRiskReason.tradeInProgress),
        ],
        backedUp: true,
        strandedAcknowledged: false,
      );

      expect(list.tradesInProgress, 2);
      expect(list.canOpenNewAddress, isTrue);
    });

    test('a payout claim or ecash blocks until acknowledged', () {
      for (final reason in [
        FundsAtRiskReason.payoutClaimOpen,
        FundsAtRiskReason.cashuWalletBalance,
      ]) {
        final risks = [_risk('o1', reason)];
        final blocked = MoveChecklist(
          risks: risks,
          backedUp: true,
          strandedAcknowledged: false,
        );
        final acknowledged = MoveChecklist(
          risks: risks,
          backedUp: true,
          strandedAcknowledged: true,
        );

        expect(blocked.strandedItems, 1, reason: '$reason');
        expect(blocked.canOpenNewAddress, isFalse, reason: '$reason');
        expect(acknowledged.canOpenNewAddress, isTrue, reason: '$reason');
      }
    });

    test('in full privacy mode trades do not come back: they block until '
        'acknowledged', () {
      final risks = [_risk('o1', FundsAtRiskReason.tradeInProgress)];
      final blocked = MoveChecklist(
        risks: risks,
        backedUp: true,
        strandedAcknowledged: false,
        fullPrivacy: true,
      );
      final acknowledged = MoveChecklist(
        risks: risks,
        backedUp: true,
        strandedAcknowledged: false,
        fullPrivacy: true,
        tradesAcknowledged: true,
      );

      expect(blocked.tradesStayBehind, isTrue);
      expect(blocked.canOpenNewAddress, isFalse);
      expect(acknowledged.canOpenNewAddress, isTrue);
    });

    test('in full privacy mode with nothing in progress nothing blocks', () {
      final list = MoveChecklist(
        risks: const [],
        backedUp: true,
        strandedAcknowledged: false,
        fullPrivacy: true,
      );

      expect(list.tradesStayBehind, isFalse);
      expect(list.canOpenNewAddress, isTrue);
    });

    test('in full privacy mode a failed check blocks the trades too', () {
      final list = MoveChecklist(
        risks: null,
        backedUp: true,
        strandedAcknowledged: true,
        fullPrivacy: true,
      );

      expect(list.tradesStayBehind, isTrue);
      expect(list.canOpenNewAddress, isFalse);
    });

    test('a check that failed blocks like a claim would', () {
      final list = MoveChecklist(
        risks: null,
        backedUp: true,
        strandedAcknowledged: false,
      );

      expect(list.unreadable, isTrue);
      expect(list.mayStrandFunds, isTrue);
      expect(list.canOpenNewAddress, isFalse);
    });
  });
}
