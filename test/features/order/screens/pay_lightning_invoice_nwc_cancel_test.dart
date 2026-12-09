import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_id.dart';
import 'package:mostro/core/automation/automation_ids.dart';
import 'package:mostro/features/about/providers/mostro_node_provider.dart';
import 'package:mostro/features/order/providers/invoice_providers.dart';
import 'package:mostro/features/order/providers/trade_state_provider.dart';
import 'package:mostro/features/order/screens/pay_lightning_invoice_screen.dart';
import 'package:mostro/features/order/widgets/invoice_widgets.dart';
import 'package:mostro/features/settings/providers/nwc_provider.dart';
import 'package:mostro/features/trades/providers/trades_providers.dart';
import 'package:mostro/l10n/app_localizations_en.dart';
import 'package:mostro/shared/widgets/nwc_pay_failure.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/src/rust/api/types.dart';

import '../../../support/fake_trades.dart';

const _id = 'order-1';

Finder _byId(String id) =>
    find.byWidgetPredicate((w) => w is AutomationId && w.id == id);

/// The maker who sells and has a wallet connected funds the trade from
/// this screen, and reopening the trade lands here again (#954). Wallet
/// mode must therefore offer the same cancel the manual QR does, but never
/// while the wallet may still be paying.
Future<void> _pump(
  WidgetTester tester, {
  required Future<void> Function(String) cancelOrder,
  required Future<PaymentResult> Function(String) payInvoice,
  Locale? locale,
  double textScale = 1,
}) async {
  final router = GoRouter(
    initialLocation: '/pay',
    routes: [
      GoRoute(
        path: AppRoute.home,
        builder: (_, _) => const Scaffold(body: Text('home')),
      ),
      GoRoute(
        path: '/pay',
        builder: (_, _) => const PayLightningInvoiceScreen(orderId: _id),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        isWalletConnectedProvider.overrideWithValue(true),
        nwcPayInvoiceActionProvider.overrideWithValue(payInvoice),
        cancelOrderActionProvider.overrideWithValue(cancelOrder),
        tradeInfoStreamProvider.overrideWith(
          (ref, id) => Stream.value(
            fakeTrade(
              id: id,
              holdInvoice: 'lnbc1000n1holdinvoice',
              amountSats: BigInt.from(1000),
            ),
          ),
        ),
        tradeStatusProvider.overrideWith(
          (ref, id) => const Stream<OrderStatus>.empty(),
        ),
        tradeUpdatesProvider.overrideWith(
          (ref) => const Stream<TradeUpdate>.empty(),
        ),
        tradeInfoProvider.overrideWith((ref, id) async => null),
        invoiceDeadlineProvider.overrideWith((ref, id) async => null),
        mostroNodeProvider.overrideWith((ref) async => null),
      ],
      child: MaterialApp.router(
        theme: buildDarkTheme(),
        locale: locale,
        builder:
            (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(textScale)),
              child: child!,
            ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

InvoiceCancelLink _cancelLink(WidgetTester tester) => tester.widget(
  find.descendant(
    of: _byId(AutomationIds.payCancel),
    matching: find.byType(InvoiceCancelLink),
  ),
);

void main() {
  testWidgets('a seller paying from a wallet can cancel the trade', (
    tester,
  ) async {
    final cancelled = <String>[];
    await _pump(
      tester,
      cancelOrder: (id) async => cancelled.add(id),
      payInvoice: (_) async => const PaymentResult(success: true),
    );

    expect(_byId(AutomationIds.payNwc), findsOneWidget);
    await tester.tap(_byId(AutomationIds.payCancel));
    await tester.pumpAndSettle();
    await tester.tap(_byId(AutomationIds.tradeCancelConfirm));
    await tester.pumpAndSettle();

    expect(cancelled, [_id]);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('no cancel is offered while the wallet is paying', (
    tester,
  ) async {
    // Cancelling while the wallet may still pay would race the payment.
    final answer = Completer<PaymentResult>();
    await _pump(
      tester,
      cancelOrder: (_) async {},
      payInvoice: (_) => answer.future,
    );

    await tester.tap(_byId(AutomationIds.payNwc));
    await tester.pump();
    expect(_cancelLink(tester).onPressed, isNull);

    // The wallet failed: the screen drops to the manual QR, whose own
    // cancel is live again.
    answer.complete(const PaymentResult(success: false, error: 'no route'));
    await tester.pumpAndSettle();
    expect(_cancelLink(tester).onPressed, isNotNull);
  });

  testWidgets('a cancel in flight takes the pay button away', (tester) async {
    // The other half of the race: once the seller confirmed the cancel, the
    // wallet must not be asked to pay.
    final sending = Completer<void>();
    var asked = 0;
    await _pump(
      tester,
      cancelOrder: (_) => sending.future,
      payInvoice: (_) async {
        asked++;
        return const PaymentResult(success: true);
      },
    );

    await tester.tap(_byId(AutomationIds.payCancel));
    await tester.pumpAndSettle();
    await tester.tap(_byId(AutomationIds.tradeCancelConfirm));
    await tester.pump();
    await tester.tap(_byId(AutomationIds.payNwc));
    await tester.pump();

    expect(asked, 0);
    sending.complete();
    await tester.pumpAndSettle();
  });

  testWidgets('the wallet pay bar fits 320 dp at 2x text in German', (
    tester,
  ) async {
    // DS-A11Y-4: a changed action bar holds at the narrowest width, the
    // largest text and the longest strings.
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await _pump(
      tester,
      cancelOrder: (_) async {},
      payInvoice: (_) async => const PaymentResult(success: true),
      locale: const Locale('de'),
      textScale: 2,
    );

    expect(tester.takeException(), isNull);
    expect(_byId(AutomationIds.payNwc), findsOneWidget);
    expect(_byId(AutomationIds.payCancel), findsOneWidget);
  });

  testWidgets('the wallet cancel clears the bottom system bar', (tester) async {
    // DS-SPC-5: the action bar sits inside the safe area, so the gesture
    // or 3-button bar never covers the cancel.
    const inset = 34.0;
    tester.view.physicalSize = const Size(390, 760);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(bottom: inset);
    tester.view.viewPadding = const FakeViewPadding(bottom: inset);
    addTearDown(tester.view.reset);

    await _pump(
      tester,
      cancelOrder: (_) async {},
      payInvoice: (_) async => const PaymentResult(success: true),
    );

    final link = tester.getRect(_byId(AutomationIds.payCancel));
    expect(link.bottom, lessThanOrEqualTo(760 - inset));
  });

  group('a wallet that did not pay (#955)', () {
    Future<void> failWith(WidgetTester tester, String error) async {
      await _pump(
        tester,
        cancelOrder: (_) async {},
        payInvoice: (_) async => PaymentResult(success: false, error: error),
      );
      expect(_byId(AutomationIds.payNwcError), findsNothing);
      await tester.tap(_byId(AutomationIds.payNwc));
      await tester.pumpAndSettle();
    }

    String word(WidgetTester tester) =>
        tester.widget<AutomationId>(_byId(AutomationIds.payNwcError)).label!;

    testWidgets('says why above the manual QR', (tester) async {
      await failWith(tester, 'not enough sats [INSUFFICIENT_BALANCE]');

      expect(_byId(AutomationIds.payInvoiceText), findsOneWidget);
      expect(word(tester), 'insufficient-balance');
      expect(
        find.text(
          NwcPayFailure.insufficientBalance.sentence(AppLocalizationsEn()),
        ),
        findsOneWidget,
      );
    });

    testWidgets('tells a wallet that never answered apart', (tester) async {
      await failWith(
        tester,
        'NWC timeout: no response received from wallet within 30s',
      );

      expect(word(tester), 'timeout');
    });

    testWidgets('reads the sentence to a screen reader, as a live region', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await failWith(
        tester,
        'NWC timeout: no response received from wallet within 30s',
      );
      final sentence = NwcPayFailure.timeout.sentence(AppLocalizationsEn());

      final node = tester.getSemantics(find.bySemanticsLabel(sentence));
      expect(node.flagsCollection.isLiveRegion, isTrue);
      expect(word(tester), 'timeout');
      semantics.dispose();
    });
  });
}
