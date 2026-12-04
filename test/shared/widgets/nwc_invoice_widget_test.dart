import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_ids.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/nwc_invoice_widget.dart';

/// With a wallet connected the buyer invoice is generated and submitted in
/// one action, so this widget is the only place the invoice exists in the UI.
/// What it exposes — and what it must refuse to expose after a failure — is
/// the whole of its contract.
void main() {
  const invoice = 'lnbc1000n1buyerinvoice';

  Future<void> pump(
    WidgetTester tester, {
    required Future<String> Function(int) generate,
    required ValueChanged<String> onConfirmed,
    required VoidCallback onFallback,
    bool reduceMotion = false,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
          child: child!,
        ),
        theme: buildDarkTheme(),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: NwcInvoiceWidget(
            amountSats: 1000,
            generateInvoice: generate,
            onInvoiceConfirmed: onConfirmed,
            onFallbackToManual: onFallback,
          ),
        ),
      ),
    );
  }

  testWidgets('exposes the submitted invoice while the send is still in flight',
      (tester) async {
    final semantics = tester.ensureSemantics();
    // The screen leaves only once the daemon answers, so the readout has to
    // survive the wait — that is the window automation reads it in.
    final sending = Completer<void>();
    var fellBack = false;

    await pump(
      tester,
      generate: (_) async => invoice,
      onConfirmed: (_) => sending.future,
      onFallback: () => fellBack = true,
    );
    await tester.pump();

    final readout = find.bySemanticsIdentifier(AutomationIds.invoiceNwcText);
    expect(readout, findsOneWidget);
    // What the platform receives: a merged readout's data, not its parts.
    final node = tester.semantics.find(readout).getSemanticsData();
    expect(node.label, invoice);
    // Flutter drops a node with an empty rect before it reaches any
    // platform's accessibility tree, so finding it here is not enough.
    expect(node.rect.isEmpty, isFalse);
    expect(fellBack, isFalse);

    sending.complete();
    await tester.pump();
    semantics.dispose();
  });

  testWidgets('waits on a still mark, not a spinner, when motion is reduced',
      (tester) async {
    // DS-MOT-3: a looping animation stops when the platform asks for no
    // animations. The readout must survive the swap, with its size.
    final semantics = tester.ensureSemantics();
    final sending = Completer<void>();

    await pump(
      tester,
      generate: (_) async => invoice,
      onConfirmed: (_) => sending.future,
      onFallback: () {},
      reduceMotion: true,
    );
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsNothing);
    final readout = find.bySemanticsIdentifier(AutomationIds.invoiceNwcText);
    final node = tester.semantics.find(readout).getSemanticsData();
    expect(node.label, invoice);
    expect(node.rect.isEmpty, isFalse);

    sending.complete();
    await tester.pump();
    semantics.dispose();
  });

  testWidgets('falls back to the manual form when the wallet generates none',
      (tester) async {
    var fellBack = false;
    String? confirmed;

    await pump(
      tester,
      generate: (_) async => throw StateError('no wallet'),
      onConfirmed: (i) => confirmed = i,
      onFallback: () => fellBack = true,
    );
    await tester.pump();

    expect(fellBack, isTrue);
    expect(confirmed, isNull);
    expect(
      find.text(
        AppLocalizations.of(
          tester.element(find.byType(NwcInvoiceWidget)),
        ).unableToGenerateInvoice,
      ),
      findsOneWidget,
    );
  });

  testWidgets('reports the error rather than a submission that never happened',
      (tester) async {
    // Generating succeeded and submitting threw: nothing reached the daemon,
    // so a readout here would name an invoice no one is going to pay.
    var fellBack = false;

    await pump(
      tester,
      generate: (_) async => invoice,
      onConfirmed: (_) => throw StateError('send failed'),
      onFallback: () => fellBack = true,
    );
    await tester.pump();

    expect(fellBack, isTrue);
    expect(
      find.bySemanticsLabel(invoice),
      findsNothing,
      reason: 'a failed submission must not leave the invoice readable',
    );
    expect(
      find.text(
        AppLocalizations.of(
          tester.element(find.byType(NwcInvoiceWidget)),
        ).unableToGenerateInvoice,
      ),
      findsOneWidget,
    );
  });
}
