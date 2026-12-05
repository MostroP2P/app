import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/services/identity_service.dart'
    show IdentityNotSaved;
import 'package:mostro/features/account/providers/backup_reminder_provider.dart';
import 'package:mostro/features/account/providers/privacy_mode_provider.dart';
import 'package:mostro/features/migration/models/web_origin.dart';
import 'package:mostro/features/migration/providers/move_banner_provider.dart';
import 'package:mostro/features/migration/providers/move_providers.dart';
import 'package:mostro/features/migration/screens/move_account_screen.dart';
import 'package:mostro/features/migration/services/forget_account.dart';
import 'package:mostro/features/migration/widgets/move_banner.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/src/rust/api/types.dart';

import '../../support/load_app_fonts.dart';

AppLocalizations _en() => lookupAppLocalizations(const Locale('en'));

FundsAtRisk _risk(FundsAtRiskReason reason) =>
    FundsAtRisk(orderId: 'o1', reason: reason);

/// What the screen opened.
final List<Uri> _opened = [];

/// How many times the account was forgotten.
var _forgotten = 0;

Future<void> _pump(
  WidgetTester tester, {
  required bool backedUp,
  Object risks = const <FundsAtRisk>[],
  bool opens = true,
  String initial = AppRoute.moveAccount,
  bool bannerShown = true,
  bool fullPrivacy = false,
  Object? forgetError,
}) async {
  _forgotten = 0;
  _opened.clear();
  final router = GoRouter(
    initialLocation: initial,
    routes: [
      GoRoute(
        path: AppRoute.home,
        builder: (_, __) => const Scaffold(body: MoveBanner()),
      ),
      GoRoute(
        path: AppRoute.moveAccount,
        builder: (_, __) => const MoveAccountScreen(),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        backupCompletedProvider.overrideWith(
          (ref) => BackupCompletedNotifier(initialValue: backedUp),
        ),
        privacyModeProvider.overrideWith(
          (ref) => PrivacyModeNotifier(initialValue: fullPrivacy),
        ),
        moveFundsAtRiskProvider.overrideWithValue(() async {
          if (risks is List<FundsAtRisk>) return risks;
          throw risks;
        }),
        openNewAddressProvider.overrideWithValue((url) async {
          _opened.add(url);
          return opens;
        }),
        onOldWebOriginProvider.overrideWithValue(true),
        forgetAccountProvider.overrideWithValue(
          (_) => ForgetAccount(
            replaceIdentity: () async {
              if (forgetError case final e?) throw e;
              _forgotten++;
            },
            forgetPrevious: () async {},
            silenceBackupReminder: () async {},
          ),
        ),
        moveBannerProvider.overrideWith((ref) => _FixedBanner(bannerShown)),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        theme: buildDarkTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

class _FixedBanner extends MoveBannerNotifier {
  _FixedBanner(bool shown) : super(onOldOrigin: false) {
    state = shown;
  }

  @override
  Future<void> snooze() async => state = false;
}

Finder _openButton() =>
    find.widgetWithText(FilledButton, _en().moveOpenNewAddress);

bool _enabled(WidgetTester tester) =>
    tester.widget<FilledButton>(_openButton()).onPressed != null;

void main() {
  setUpAll(loadAppFonts);

  testWidgets('nothing held and backed up: opens the new address on its '
      'import screen', (tester) async {
    await _pump(tester, backedUp: true);
    final l10n = _en();

    expect(find.text(l10n.moveStepTradesNone), findsOneWidget);
    expect(find.text(l10n.moveStepFundsNone), findsOneWidget);
    expect(find.text(l10n.moveStepBackupDone), findsOneWidget);
    await tester.tap(_openButton());
    await tester.pumpAndSettle();

    expect(_opened, [newAddressMigrateUrl]);
  });

  testWidgets('words not backed up: the new address stays closed and the '
      'backup is offered', (tester) async {
    await _pump(tester, backedUp: false);

    expect(_enabled(tester), isFalse);
    expect(find.text(_en().moveStepBackupAction), findsOneWidget);
  });

  testWidgets('trades in progress warn without blocking', (tester) async {
    await _pump(
      tester,
      backedUp: true,
      risks: [_risk(FundsAtRiskReason.sellerEscrowLocked)],
    );

    expect(find.text(_en().moveStepTradesSome(1)), findsOneWidget);
    expect(_enabled(tester), isTrue);
  });

  testWidgets('in full privacy mode trades in progress block until their '
      'loss is acknowledged', (tester) async {
    await _pump(
      tester,
      backedUp: true,
      fullPrivacy: true,
      risks: [_risk(FundsAtRiskReason.sellerEscrowLocked)],
    );
    final l10n = _en();

    expect(find.text(l10n.moveStepTradesSomePrivate(1)), findsOneWidget);
    expect(_enabled(tester), isFalse);
    await tester.tap(find.text(l10n.moveStepFundsAcknowledge));
    await tester.pumpAndSettle();

    expect(_enabled(tester), isTrue);
  });

  testWidgets('a payout claim blocks until the loss is acknowledged', (
    tester,
  ) async {
    await _pump(
      tester,
      backedUp: true,
      risks: [_risk(FundsAtRiskReason.payoutClaimOpen)],
    );
    final l10n = _en();

    expect(find.text(l10n.moveStepFundsSome), findsOneWidget);
    expect(_enabled(tester), isFalse);
    await tester.tap(find.text(l10n.moveStepFundsAcknowledge));
    await tester.pumpAndSettle();

    expect(_enabled(tester), isTrue);
  });

  testWidgets('a check that fails blocks the same way', (tester) async {
    await _pump(tester, backedUp: true, risks: Exception('bridge'));

    expect(find.text(_en().moveStepFundsUnknown), findsOneWidget);
    expect(_enabled(tester), isFalse);
  });

  testWidgets('a tab the browser refused is told', (tester) async {
    await _pump(tester, backedUp: true, opens: false);

    await tester.tap(_openButton());
    await tester.pumpAndSettle();

    expect(find.text(_en().moveOpenFailed), findsOneWidget);
  });

  group('forget the account here', () {
    testWidgets('is offered only once the move can be made', (tester) async {
      await _pump(tester, backedUp: false);

      expect(find.text(_en().moveForgetLink), findsNothing);
    });

    testWidgets('asks first, and Cancel forgets nothing', (tester) async {
      await _pump(tester, backedUp: true);
      final l10n = _en();

      await tester.tap(find.text(l10n.moveForgetLink));
      await tester.pumpAndSettle();
      expect(find.text(l10n.moveForgetDialogTitle), findsOneWidget);
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();

      expect(_forgotten, 0);
    });

    testWidgets('confirmed, forgets and opens Book', (tester) async {
      await _pump(tester, backedUp: true);
      final l10n = _en();

      await tester.tap(find.text(l10n.moveForgetLink));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.moveForgetConfirm));
      await tester.pumpAndSettle();

      expect(_forgotten, 1);
      expect(find.text(l10n.moveForgetDone), findsOneWidget);
      expect(find.byType(MoveAccountScreen), findsNothing);
    });

    testWidgets('a refusal stays and says nothing changed', (tester) async {
      await _pump(tester, backedUp: true, forgetError: Exception('refused'));
      final l10n = _en();

      await tester.tap(find.text(l10n.moveForgetLink));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.moveForgetConfirm));
      await tester.pumpAndSettle();

      expect(find.text(l10n.moveForgetFailed), findsOneWidget);
      expect(find.byType(MoveAccountScreen), findsOneWidget);
    });

    testWidgets('a replacement storage did not take is told as such, not as '
        'nothing changed', (tester) async {
      await _pump(
        tester,
        backedUp: true,
        forgetError: IdentityNotSaved(Exception('secure storage')),
      );
      final l10n = _en();

      await tester.tap(find.text(l10n.moveForgetLink));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.moveForgetConfirm));
      await tester.pumpAndSettle();

      expect(find.text(l10n.moveForgetNotSaved), findsOneWidget);
      expect(find.text(l10n.moveForgetFailed), findsNothing);
      expect(find.byType(MoveAccountScreen), findsOneWidget);
    });
  });

  group('MoveBanner', () {
    testWidgets('leads to the move', (tester) async {
      await _pump(tester, backedUp: true, initial: AppRoute.home);

      await tester.tap(find.text(_en().moveBannerAction));
      await tester.pumpAndSettle();

      expect(find.byType(MoveAccountScreen), findsOneWidget);
    });

    testWidgets('"Not now" hides it', (tester) async {
      await _pump(tester, backedUp: true, initial: AppRoute.home);

      await tester.tap(find.text(_en().moveBannerNotNow));
      await tester.pumpAndSettle();

      expect(find.text(_en().moveBannerTitle), findsNothing);
    });

    testWidgets('renders nothing while not shown', (tester) async {
      await _pump(
        tester,
        backedUp: true,
        initial: AppRoute.home,
        bannerShown: false,
      );

      expect(find.text(_en().moveBannerTitle), findsNothing);
    });
  });
}
