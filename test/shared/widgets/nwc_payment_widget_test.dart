import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_ids.dart';
import 'package:mostro/features/order/widgets/invoice_widgets.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/nwc_payment_widget.dart';

/// With a wallet connected the hold invoice is never drawn: the wallet pays
/// it. The readout is the only place a driver can learn which invoice the
/// app is about to pay, so it has to reach the accessibility tree.
void main() {
  const invoice = 'lnbc1000n1holdinvoice';

  Future<void> pump(WidgetTester tester, {String? invoiceId}) =>
      tester.pumpWidget(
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
              onFallbackToManual: () {},
              invoiceAutomationId: invoiceId,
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
}
