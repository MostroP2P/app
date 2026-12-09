import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/services/identity_service.dart'
    show IdentityNotSaved, PreviousIdentityNotReloaded;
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
  Future<void>? forgetGate,
  bool oldOrigin = true,
  Locale? locale,
  Size size = const Size(400, 800),
  double textScale = 1,
  Stream<BondClaimUpdate>? claimUpdates,
  Future<Stream<Object?>> Function()? subscribeClaims,
}) async {
  _forgotten = 0;
  _opened.clear();
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: initial,
    routes: [
      GoRoute(
        path: AppRoute.home,
        builder:
            (_, __) => Scaffold(
              body: LayoutBuilder(
                builder:
                    (_, constraints) =>
                        MoveBanner(bookHeight: constraints.maxHeight),
              ),
            ),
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
          final now = risks is List<FundsAtRisk> Function() ? risks() : risks;
          if (now is List<FundsAtRisk>) return now;
          throw now;
        }),
        moveClaimUpdatesProvider.overrideWithValue(
          subscribeClaims ?? () async => claimUpdates ?? const Stream.empty(),
        ),
        openNewAddressProvider.overrideWithValue((url) async {
          _opened.add(url);
          return opens;
        }),
        onOldWebOriginProvider.overrideWithValue(oldOrigin),
        forgetAccountProvider.overrideWithValue(
          (_) => ForgetAccount(
            replaceIdentity: () async {
              if (forgetGate != null) await forgetGate;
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

  testWidgets('claims it cannot follow block like a check that fails', (
    tester,
  ) async {
    // An empty first read is not enough: without the claim listener a payout
    // claim stored later never reaches the gate.
    await _pump(
      tester,
      backedUp: true,
      subscribeClaims: () async => throw Exception('bridge'),
    );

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
    testWidgets('is never offered on the new address', (tester) async {
      await _pump(tester, backedUp: true, oldOrigin: false);

      expect(find.text(_en().moveForgetLink), findsNothing);
    });

    testWidgets('the answer stays busy until forgetting ends, and runs once', (
      tester,
    ) async {
      final gate = Completer<void>();
      await _pump(tester, backedUp: true, forgetGate: gate.future);
      final l10n = _en();

      await tester.tap(find.text(l10n.moveForgetLink));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.moveForgetConfirm).last);
      await tester.pump();

      // Still open, the answer a spinner: a second press cannot start again.
      expect(find.text(l10n.moveForgetDialogTitle), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      gate.complete();
      await tester.pumpAndSettle();

      expect(_forgotten, 1);
      expect(find.text(l10n.moveForgetDone), findsOneWidget);
    });

    testWidgets('a previous account that could not be loaded again is told '
        'as such, not as nothing changed', (tester) async {
      await _pump(
        tester,
        backedUp: true,
        forgetError: PreviousIdentityNotReloaded(Exception('reload')),
      );
      final l10n = _en();

      await tester.tap(find.text(l10n.moveForgetLink));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.moveForgetConfirm).last);
      await tester.pumpAndSettle();

      expect(
        find.text(l10n.identitySwapPreviousNotReloadedMessage),
        findsOneWidget,
      );
      expect(find.text(l10n.moveForgetFailed), findsNothing);
      expect(find.byType(MoveAccountScreen), findsOneWidget);
    });

    testWidgets('the confirmation lays out at 320 dp, 2x text, in German '
        '(DS-A11Y-4)', (tester) async {
      await _pump(
        tester,
        backedUp: true,
        locale: const Locale('de'),
        size: const Size(320, 640),
        textScale: 2,
      );
      final de = lookupAppLocalizations(const Locale('de'));

      await tester.tap(find.text(de.moveForgetLink));
      await tester.pumpAndSettle();

      expect(find.text(de.moveForgetDialogTitle), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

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
      await tester.tap(find.text(l10n.moveForgetConfirm).last);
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
      await tester.tap(find.text(l10n.moveForgetConfirm).last);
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
      await tester.tap(find.text(l10n.moveForgetConfirm).last);
      await tester.pumpAndSettle();

      expect(find.text(l10n.moveForgetNotSaved), findsOneWidget);
      expect(find.text(l10n.moveForgetFailed), findsNothing);
      expect(find.byType(MoveAccountScreen), findsOneWidget);
    });
  });

  testWidgets('a payout claim stored while the screen is open is read '
      'before the new address opens', (tester) async {
    var held = <FundsAtRisk>[];
    final claims = StreamController<BondClaimUpdate>();
    addTearDown(claims.close);
    await _pump(
      tester,
      backedUp: true,
      risks: () => held,
      claimUpdates: claims.stream,
    );
    expect(_enabled(tester), isTrue);

    held = [_risk(FundsAtRiskReason.payoutClaimOpen)];
    claims.add(
      const BondClaimUpdate(
        orderId: 'o1',
        nodePubkey: 'n',
        phase: BondClaimPhase.pending,
      ),
    );
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text(_en().moveStepFundsSome), findsOneWidget);
    expect(_enabled(tester), isFalse);
  });

  testWidgets('a payout claim stored during the first read still reaches '
      'the gate', (tester) async {
    // The node's claim stream is broadcast: an update sent before the screen
    // listens is gone. This one lands while the first read runs, after it
    // has looked, so only a listener already in place sees it.
    final claims = StreamController<BondClaimUpdate>.broadcast();
    addTearDown(claims.close);
    var reads = 0;
    List<FundsAtRisk> held() {
      reads++;
      if (reads > 1) return [_risk(FundsAtRiskReason.payoutClaimOpen)];
      claims.add(
        const BondClaimUpdate(
          orderId: 'o1',
          nodePubkey: 'n',
          phase: BondClaimPhase.pending,
        ),
      );
      return [];
    }

    await _pump(
      tester,
      backedUp: true,
      risks: held,
      claimUpdates: claims.stream,
    );

    expect(find.text(_en().moveStepFundsSome), findsOneWidget);
    expect(_enabled(tester), isFalse);
  });

  testWidgets('listens for claims before it first reads', (tester) async {
    final order = <String>[];
    await _pump(
      tester,
      backedUp: true,
      risks: () {
        order.add('read');
        return <FundsAtRisk>[];
      },
      subscribeClaims: () async {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        order.add('listening');
        return const Stream.empty();
      },
    );

    expect(order, ['listening', 'read']);
  });

  testWidgets('each check announces what it found', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pump(
      tester,
      backedUp: false,
      risks: [_risk(FundsAtRiskReason.payoutClaimOpen)],
    );
    final l10n = _en();

    for (final status in [
      l10n.moveStepTradesNone,
      l10n.moveStepFundsSome,
      l10n.moveStepBackupNeeded,
    ]) {
      final node = tester.getSemantics(find.text(status));
      expect(node.flagsCollection.isLiveRegion, isTrue, reason: status);
    }
    semantics.dispose();
  });

  group('at 320 dp, 2x text, in German (DS-A11Y-4)', () {
    const narrow = Size(320, 640);

    testWidgets('the warnings lay out', (tester) async {
      await _pump(
        tester,
        backedUp: true,
        risks: [_risk(FundsAtRiskReason.sellerEscrowLocked)],
        locale: const Locale('de'),
        size: narrow,
        textScale: 2,
      );

      expect(tester.takeException(), isNull);
    });

    testWidgets('every check blocking lays out', (tester) async {
      await _pump(
        tester,
        backedUp: false,
        fullPrivacy: true,
        risks: [
          _risk(FundsAtRiskReason.sellerEscrowLocked),
          _risk(FundsAtRiskReason.payoutClaimOpen),
        ],
        locale: const Locale('de'),
        size: narrow,
        textScale: 2,
      );

      expect(tester.takeException(), isNull);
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

    testWidgets('is left out in landscape, where the book has no room', (
      tester,
    ) async {
      await _pump(
        tester,
        backedUp: true,
        initial: AppRoute.home,
        size: const Size(800, 360),
      );

      expect(find.text(_en().moveBannerTitle), findsNothing);
    });

    testWidgets('is left out where a third of the book cannot hold its '
        'actions', (tester) async {
      // The real Book at 320 dp and 2x text: home_move_banner_test.dart.
      await _pump(
        tester,
        backedUp: true,
        initial: AppRoute.home,
        locale: const Locale('de'),
        size: const Size(320, 360),
        textScale: 2,
      );
      final de = lookupAppLocalizations(const Locale('de'));

      expect(tester.takeException(), isNull);
      expect(find.text(de.moveBannerTitle), findsNothing);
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
