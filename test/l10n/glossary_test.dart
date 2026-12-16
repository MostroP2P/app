import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// DS-L10N-4: one word per concept, and no protocol jargon shown as a term.
/// Reads the ARB sources, so a new string that drifts fails here before a
/// screen shows it.
void main() {
  const locales = ['en', 'es', 'fr', 'de', 'it', 'nl', 'pt', 'ca'];

  Map<String, String> arb(String locale) {
    final raw =
        jsonDecode(File('lib/l10n/app_$locale.arb').readAsStringSync())
            as Map<String, dynamic>;
    return {
      for (final e in raw.entries)
        if (!e.key.startsWith('@') && e.value is String)
          e.key: e.value as String,
    };
  }

  // The glossary's retired verbs for ticking a payment method, in every
  // gender and number. "ausgewählt" (the glossary's German) is not
  // "gewählt": no word boundary inside it.
  final chosen = RegExp(
    r'\b(chosen|elegid[oa]s?|escolhid[oa]s?|choisie?s?|scelt[oaie]|gekozen'
    r'|triats?|triad(?:a|es)|gewählt(?:e[nmrs]?)?)\b',
    caseSensitive: false,
  );

  test('the guard knows every gender and number of "chosen"', () {
    const retired = [
      'chosen',
      'elegido', 'elegida', 'elegidos', 'elegidas',
      'escolhido', 'escolhida', 'escolhidos', 'escolhidas',
      'triat', 'triada', 'triats', 'triades',
      'choisi', 'choisie', 'choisis', 'choisies',
      'scelto', 'scelta', 'scelti', 'scelte',
      'gekozen',
      'gewählt', 'gewählte', 'gewählten', 'gewählter', 'gewähltes',
    ];
    for (final word in retired) {
      expect(chosen.hasMatch('2 méthodes $word'), isTrue, reason: word);
    }
    // The glossary's own words never trip it.
    for (final word in [
      'selected', 'seleccionadas', 'sélectionnées', 'selezionate',
      'geselecteerd', 'ausgewählt', 'ausgewählte', 'selecionadas',
      'seleccionats',
    ]) {
      expect(chosen.hasMatch('2 $word'), isFalse, reason: word);
    }
  });

  for (final locale in locales) {
    test('$locale: payment methods are "selected", never "chosen"', () {
      final drift = {
        for (final e in arb(locale).entries)
          if (e.key.startsWith('paymentMethod') && chosen.hasMatch(e.value))
            e.key: e.value,
      };
      expect(drift, isEmpty);
    });

    // A stablecoin trade is paid in a coin, not in fiat (#884): what a trade
    // says about the buyer's leg calls it the payment, as its action does.
    test('$locale: the buyer\'s leg of a trade is the payment, not fiat', () {
      final strings = arb(locale);
      const leg = [
        'tradeStepFiatBuyer',
        'tradeStepFiatSeller',
        'tradeBodyWaitingPaymentBuyer',
        'tradeBodyWaitingPaymentBuyerCashu',
        'tradeInstructionFiatSentBuyer',
        'tradeInstructionFiatSentSeller',
        'tradeCardActiveMessage',
        'tradeCardFiatSentTitle',
        'tradeCardFiatSentMessage',
        'fiatSentFailed',
      ];
      final drift = {
        for (final key in leg)
          if (strings[key]!.toLowerCase().contains('fiat')) key: strings[key],
      };
      expect(drift, isEmpty);
    });

    test('$locale: the hold invoice is explained, not named as a term', () {
      final strings = arb(locale);
      for (final key in ['invoiceHoldNote', 'bondWhyHold']) {
        final value = strings[key];
        expect(value, isNotNull, reason: key);
        expect(value, isNot(contains('{hold}')), reason: key);
        expect(
          RegExp(r'\bhold\b', caseSensitive: false).hasMatch(value!),
          isFalse,
          reason: '$key: $value',
        );
      }
    });
  }
}
