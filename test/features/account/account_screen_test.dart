import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_ids.dart';
import 'package:mostro/features/account/models/backup_rules.dart';
import 'package:mostro/features/account/providers/backup_reminder_provider.dart';
import 'package:mostro/core/services/identity_service.dart';
import 'package:mostro/features/account/providers/identity_problem_provider.dart';
import 'package:mostro/features/account/providers/privacy_mode_provider.dart';
import 'package:mostro/features/account/screens/account_screen.dart';
import 'package:mostro/features/account/widgets/backup_widgets.dart';
import 'package:mostro/l10n/app_localizations.dart';

import '../../support/my_reputation_fixtures.dart';

const _words = <String>[
  'prefer',
  'olympic',
  'float',
  'negative',
  'alarm',
  'mechanic',
  'capital',
  'because',
  'sausage',
  'struggle',
  'travel',
  'trade',
];

/// The label of the semantics node carrying [identifier]. `getSemantics`
/// on the finder answers with the merged parent, whose label is empty; the
/// readout's own node, a child of it, is the one a driver reads.
String? _labelOf(WidgetTester tester, String identifier) {
  String? found;
  void walk(SemanticsNode node) {
    if (node.identifier == identifier) found = node.label;
    node.visitChildren((child) {
      walk(child);
      return found == null;
    });
  }

  walk(tester.getSemantics(find.bySemanticsIdentifier(identifier)));
  return found;
}

Future<void> _pumpAccount(
  WidgetTester tester, {
  required bool backedUp,
  Future<String?> Function()? publicKey,
  bool privacyMode = false,
  List<Override> reputation = const [],
  Future<bool> Function()? pendingWipe,
  IdentityProblem? identityProblem,
  Size size = const Size(360, 760),
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...(reputation.isEmpty ? myReputationOverrides() : reputation),
        identityProblemProvider.overrideWithValue(identityProblem),
        backupCompletedProvider.overrideWith(
          (ref) => BackupCompletedNotifier(initialValue: backedUp),
        ),
        backupReminderProvider.overrideWith(
          (ref) => BackupReminderNotifier(initialValue: !backedUp),
        ),
        privacyModeProvider.overrideWith(
          (ref) => PrivacyModeNotifier(initialValue: privacyMode),
        ),
      ],
      child: MaterialApp(
        theme: buildDarkTheme(),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder:
            (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(textScale)),
              child: child!,
            ),
        home: AccountScreen(
          debugWords: _words,
          debugPublicKey: publicKey,
          debugPendingWipe: pendingWipe ?? () async => false,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  late AppLocalizations l10n;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  group('pending wipe (issue #555)', () {
    testWidgets('the warning shows while the marker is set', (tester) async {
      await _pumpAccount(tester, backedUp: true, pendingWipe: () async => true);

      expect(find.text(l10n.pendingWipeBannerTitle), findsOneWidget);
      expect(find.text(l10n.pendingWipeBannerBody), findsOneWidget);
    });

    testWidgets('no marker, no warning', (tester) async {
      await _pumpAccount(
        tester,
        backedUp: true,
        pendingWipe: () async => false,
      );

      expect(find.text(l10n.pendingWipeBannerTitle), findsNothing);
    });

    testWidgets('a marker that cannot be read hides the warning', (
      tester,
    ) async {
      await _pumpAccount(
        tester,
        backedUp: true,
        pendingWipe: () async => throw StateError('no database'),
      );

      expect(find.text(l10n.pendingWipeBannerTitle), findsNothing);
      expect(tester.takeException(), isNull);
    });

    // DS-A11Y-2: the marker is read after the screen is up, so the warning
    // appears while the user watches and must be announced.
    testWidgets('the warning is announced when it appears', (tester) async {
      final pending = Completer<bool>();
      await _pumpAccount(
        tester,
        backedUp: true,
        pendingWipe: () => pending.future,
      );
      expect(find.text(l10n.pendingWipeBannerTitle), findsNothing);

      pending.complete(true);
      await tester.pumpAndSettle();

      expect(
        tester.getSemantics(find.text(l10n.pendingWipeBannerTitle)),
        isSemantics(isLiveRegion: true),
      );
    });

    // DS-SPC-5: 320 dp, 2× text, German — next to the backup banner, the
    // case the warning shares the screen with the longest copy.
    testWidgets('fits at 320 dp with 2× text in German', (tester) async {
      final de = await AppLocalizations.delegate.load(const Locale('de'));
      await _pumpAccount(
        tester,
        backedUp: false,
        pendingWipe: () async => true,
        size: const Size(320, 760),
        locale: const Locale('de'),
        textScale: 2,
      );

      expect(tester.takeException(), isNull);
      expect(find.text(de.pendingWipeBannerTitle), findsOneWidget);
      expect(find.text(de.pendingWipeBannerBody), findsOneWidget);
    });
  });

  // DS-A11Y-4: 320 dp, 2× text, German (#981).
  testWidgets('the question before replacing an unreadable user fits', (
    tester,
  ) async {
    final de = await AppLocalizations.delegate.load(const Locale('de'));
    await _pumpAccount(
      tester,
      backedUp: false,
      identityProblem: IdentityProblem.unreadable,
      size: const Size(320, 760),
      locale: const Locale('de'),
      textScale: 2,
    );
    final generate = find.text(de.generateNewUserButton);
    await tester.ensureVisible(generate);
    await tester.tap(generate);
    await tester.pumpAndSettle();

    expect(find.text(de.replaceUnreadableIdentityBody), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('own reputation (#755)', () {
    testWidgets('shows the node\'s last answer', (tester) async {
      await _pumpAccount(
        tester,
        backedUp: true,
        reputation: myReputationOverrides(
          cached: sampleMyReputation,
          nodeName: 'Mostro P2P',
        ),
      );

      expect(find.text(l10n.myReputationTitle), findsOneWidget);
      expect(find.text('4.8'), findsOneWidget);
      expect(find.text(l10n.myReputationOnNode('Mostro P2P')), findsOneWidget);
    });

    testWidgets('opening the screen asks the node again', (tester) async {
      var asked = 0;

      await _pumpAccount(
        tester,
        backedUp: true,
        reputation: myReputationOverrides(onRefresh: () => asked++),
      );

      expect(asked, 1);
    });

    testWidgets('full privacy asks nothing and says why', (tester) async {
      var asked = 0;

      await _pumpAccount(
        tester,
        backedUp: true,
        privacyMode: true,
        reputation: myReputationOverrides(
          cached: sampleMyReputation,
          onRefresh: () => asked++,
        ),
      );

      expect(asked, 0);
      expect(find.text(l10n.myReputationPrivacyMode), findsOneWidget);
      expect(find.text('4.8'), findsNothing);
    });
  });

  group('not backed up (15a)', () {
    testWidgets('shows only the banner, never the words card', (tester) async {
      await _pumpAccount(tester, backedUp: false);

      expect(find.text(l10n.backupBannerTitle), findsOneWidget);
      expect(find.text(l10n.secretWordsTitle), findsNothing);
      expect(find.text(l10n.showWordsButton), findsNothing);
    });

    testWidgets('the banner opens the sheet, and "later" keeps the banner', (
      tester,
    ) async {
      await _pumpAccount(tester, backedUp: false);

      await tester.tap(find.text(l10n.backupBannerTitle));
      await tester.pumpAndSettle();
      expect(find.text(l10n.backupNowButton), findsOneWidget);

      await tester.tap(find.text(l10n.backupLaterButton));
      await tester.pumpAndSettle();

      expect(find.text(l10n.backupNowButton), findsNothing);
      expect(find.text(l10n.backupBannerTitle), findsOneWidget);
    });
  });

  group('backed up (15b)', () {
    testWidgets('shows only the words card, masked, with the chip', (
      tester,
    ) async {
      await _pumpAccount(tester, backedUp: true);

      expect(find.text(l10n.backupBannerTitle), findsNothing);
      expect(find.text(l10n.secretWordsTitle), findsOneWidget);
      expect(find.text(l10n.backedUpBadgeLabel), findsOneWidget);
      expect(find.text(backupWordMask), findsNWidgets(12));
      expect(find.text('prefer'), findsNothing);
    });

    testWidgets('Show words reveals the 12 words with Hide and Copy only', (
      tester,
    ) async {
      await _pumpAccount(tester, backedUp: true);

      await tester.tap(find.text(l10n.showWordsButton));
      await tester.pumpAndSettle();

      for (final word in _words) {
        expect(find.text(word), findsOneWidget);
      }
      expect(find.text(backupWordMask), findsNothing);
      expect(find.text(l10n.hideButtonLabel), findsOneWidget);
      expect(find.text(l10n.copyButtonLabel), findsOneWidget);
      expect(find.byType(Checkbox), findsNothing);
    });

    testWidgets('Hide masks the words again', (tester) async {
      await _pumpAccount(tester, backedUp: true);
      await tester.tap(find.text(l10n.showWordsButton));
      await tester.pumpAndSettle();

      await tester.tap(find.text(l10n.hideButtonLabel));
      await tester.pumpAndSettle();

      expect(find.text(backupWordMask), findsNWidgets(12));
      expect(find.text('prefer'), findsNothing);
    });

    testWidgets('Copy puts the space-separated phrase on the clipboard', (
      tester,
    ) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await _pumpAccount(tester, backedUp: true);
      await tester.tap(find.text(l10n.showWordsButton));
      await tester.pumpAndSettle();

      await tester.tap(find.text(l10n.copyButtonLabel));
      await tester.pump();

      expect(copied, _words.join(' '));
      // Let the check turn back into the copy icon so no timer is left.
      await tester.pump(backupCopyFeedback);
    });
  });

  group('keys.public_key readout (automation contract)', () {
    const key =
        'f00d000000000000000000000000000000000000000000000000000000000001';

    testWidgets('carries the full key once it is loaded', (tester) async {
      await _pumpAccount(tester, backedUp: true, publicKey: () async => key);

      expect(_labelOf(tester, AutomationIds.keysPublicKey), key);
    });

    testWidgets('is absent until the key is loaded — never an empty label', (
      tester,
    ) async {
      // A black-box driver that finds the identifier must read the key; one
      // that could find it first with '' would make identity checks
      // timing-dependent.
      final loading = Completer<String?>();
      await _pumpAccount(
        tester,
        backedUp: false,
        publicKey: () => loading.future,
      );

      expect(
        find.bySemanticsIdentifier(AutomationIds.keysPublicKey),
        findsNothing,
      );

      loading.complete(key);
      await tester.pumpAndSettle();
      expect(
        find.bySemanticsIdentifier(AutomationIds.keysPublicKey),
        findsOneWidget,
      );
    });

    testWidgets('does not move the visible cards', (tester) async {
      // The readout sits over the viewport, outside its spaced block list.
      await _pumpAccount(tester, backedUp: false, publicKey: () async => null);
      final without = tester.getTopLeft(find.text(l10n.backupBannerTitle));

      await _pumpAccount(tester, backedUp: false, publicKey: () async => key);
      final with_ = tester.getTopLeft(find.text(l10n.backupBannerTitle));

      expect(with_, without);
    });
  });
}
