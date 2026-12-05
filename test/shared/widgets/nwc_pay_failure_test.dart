import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/features/order/widgets/invoice_widgets.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/l10n/app_localizations_de.dart';
import 'package:mostro/l10n/app_localizations_en.dart';
import 'package:mostro/shared/widgets/nwc_pay_failure.dart';

void main() {
  group('NwcPayFailure.fromError', () {
    // The Rust client reports a NIP-47 error as "<message> [<CODE>]" and a
    // wallet that never answers as "NWC timeout: ..." (rust/src/nwc/client.rs).
    final cases = {
      'not enough sats [INSUFFICIENT_BALANCE]':
          NwcPayFailure.insufficientBalance,
      'budget used [QUOTA_EXCEEDED]': NwcPayFailure.quotaExceeded,
      'not allowed [RESTRICTED]': NwcPayFailure.restricted,
      'no route [PAYMENT_FAILED]': NwcPayFailure.paymentFailed,
      'NWC timeout: no response received from wallet within 30s':
          NwcPayFailure.timeout,
      'slow down [RATE_LIMITED]': NwcPayFailure.other,
      'Unexpected response from wallet': NwcPayFailure.other,
    };
    for (final MapEntry(key: error, value: expected) in cases.entries) {
      test('reads "$error" as ${expected.name}', () {
        expect(NwcPayFailure.fromError(error), expected);
      });
    }

    test('reads a missing reason as other', () {
      expect(NwcPayFailure.fromError(null), NwcPayFailure.other);
    });
  });

  test('each reason has a distinct kebab-case machine word', () {
    final words = NwcPayFailure.values.map((f) => f.word).toList();

    expect(words, [
      'insufficient-balance',
      'quota-exceeded',
      'restricted',
      'payment-failed',
      'timeout',
      'other',
    ]);
  });

  test('each reason has its own sentence', () {
    final l10n = AppLocalizationsEn();
    final sentences = NwcPayFailure.values.map((f) => f.sentence(l10n)).toSet();

    expect(sentences, hasLength(NwcPayFailure.values.length));
    expect(sentences, everyElement(isNotEmpty));
  });

  testWidgets('the longest notice wraps at 320 dp, 2x text, in German', (
    tester,
  ) async {
    // The notice is prose of varying length above the QR: it has to wrap,
    // never overflow, at the narrowest width and the largest text.
    final de = AppLocalizationsDe();
    final longest = NwcPayFailure.values
        .map((f) => f.sentence(de))
        .reduce((a, b) => a.length >= b.length ? a : b);
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: buildDarkTheme(),
        locale: const Locale('de'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder:
            (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(2)),
              child: child!,
            ),
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: kInvoiceGutter),
            child: InvoiceValidationRow(text: longest, isValid: false),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text(longest), findsOneWidget);
  });
}
