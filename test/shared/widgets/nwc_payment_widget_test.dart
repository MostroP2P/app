import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_ids.dart';
import 'package:mostro/features/order/widgets/invoice_widgets.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/nwc_pay_failure.dart';
import 'package:mostro/shared/widgets/nwc_payment_widget.dart';
import 'package:mostro/src/rust/api/types.dart' show PaymentResult;

/// With a wallet connected the hold invoice is never drawn: the wallet pays
/// it. The readout is the only place a driver can learn which invoice the
/// app is about to pay, so it has to reach the accessibility tree.
void main() {
  const invoice = 'lnbc1000n1holdinvoice';

  Future<void> pump(
    WidgetTester tester, {
    String? invoiceId,
    Future<PaymentResult> Function(String)? payInvoice,
    ValueChanged<bool>? onPayingChanged,
    bool enabled = true,
    ValueChanged<NwcPayFailure>? onFallbackToManual,
  }) => tester.pumpWidget(
    MaterialApp(
      theme: buildDarkTheme(),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: NwcPaymentWidget(
          bolt11: invoice,
          amountSats: 1000,
          onPaymentSuccess: () {},
          onFallbackToManual: onFallbackToManual ?? (_) {},
          invoiceAutomationId: invoiceId,
          payInvoice: payInvoice,
          onPayingChanged: onPayingChanged,
          enabled: enabled,
        ),
      ),
    ),
  );

  testWidgets('exposes the hold invoice on a node that has a size', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, invoiceId: AutomationIds.payInvoiceText);

    final readout = find.bySemanticsIdentifier(AutomationIds.payInvoiceText);
    expect(readout, findsOneWidget);
    // What the platform receives: a merged readout's data, not its parts.
    final node = tester.semantics.find(readout).getSemanticsData();
    expect(node.label, invoice);
    // Flutter drops a node with an empty rect before it reaches any
    // platform's accessibility tree, so finding it here is not enough.
    expect(node.rect.isEmpty, isFalse);
    semantics.dispose();
  });

  testWidgets('keeps the pay button its own node', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, invoiceId: AutomationIds.payInvoiceText);

    expect(find.bySemanticsIdentifier(AutomationIds.payNwc), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('pays from the shared primary call to action', (tester) async {
    // DS-CMP-3: one primary call to action per state, drawn by the shared
    // component, so its radius and palette match the manual pay screen.
    await pump(tester, invoiceId: AutomationIds.payInvoiceText);

    expect(find.byType(InvoicePrimaryButton), findsOneWidget);
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('omits the readout when the screen names none', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);

    expect(find.bySemanticsLabel(invoice), findsNothing);
    expect(find.bySemanticsIdentifier(AutomationIds.payNwc), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('says when a payment goes out and when it is over', (
    tester,
  ) async {
    // The screen must not offer a cancel while the wallet may still pay:
    // this is how it learns the payment is in flight.
    final paying = <bool>[];
    final answer = Completer<PaymentResult>();
    await pump(
      tester,
      invoiceId: AutomationIds.payInvoiceText,
      payInvoice: (_) => answer.future,
      onPayingChanged: paying.add,
    );

    await tester.tap(find.byType(InvoicePrimaryButton));
    await tester.pump();
    expect(paying, [true]);

    answer.complete(const PaymentResult(success: false, error: 'no route'));
    await tester.pump();
    expect(paying, [true, false]);
  });

  testWidgets('pays nothing while disabled', (tester) async {
    // A cancel in flight disables the pay button, so the two cannot race.
    var asked = 0;
    await pump(
      tester,
      invoiceId: AutomationIds.payInvoiceText,
      payInvoice: (_) async {
        asked++;
        return const PaymentResult(success: true);
      },
      enabled: false,
    );

    await tester.tap(find.byType(InvoicePrimaryButton));
    await tester.pump();
    expect(asked, 0);
  });

  testWidgets('tells the screen why the wallet did not pay', (tester) async {
    // #955: the screen says why it fell back to the QR.
    final reasons = <NwcPayFailure>[];
    await pump(
      tester,
      payInvoice:
          (_) async => const PaymentResult(
            success: false,
            error: 'not enough sats [INSUFFICIENT_BALANCE]',
          ),
      onFallbackToManual: reasons.add,
    );

    await tester.tap(find.byType(InvoicePrimaryButton));
    await tester.pumpAndSettle();

    expect(reasons, [NwcPayFailure.insufficientBalance]);
  });

  testWidgets('reads a payment that threw as other', (tester) async {
    final reasons = <NwcPayFailure>[];
    await pump(
      tester,
      payInvoice: (_) async => throw Exception('NoWalletConnected'),
      onFallbackToManual: reasons.add,
    );

    await tester.tap(find.byType(InvoicePrimaryButton));
    await tester.pumpAndSettle();

    expect(reasons, [NwcPayFailure.other]);
  });
}
