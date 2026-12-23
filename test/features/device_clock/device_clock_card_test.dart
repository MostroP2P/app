import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/services/identity_service.dart';
import 'package:mostro/features/account/providers/identity_problem_provider.dart';
import 'package:mostro/features/account/widgets/identity_problem_card.dart';
import 'package:mostro/features/device_clock/providers/device_clock_provider.dart';
import 'package:mostro/features/device_clock/widgets/device_clock_card.dart';
import 'package:mostro/features/home/providers/home_order_providers.dart';
import 'package:mostro/features/home/screens/home_screen.dart';
import 'package:mostro/features/trades/providers/trades_providers.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/src/rust/api/device_clock.dart';

import '../../support/load_app_fonts.dart';

final _en = lookupAppLocalizations(const Locale('en'));
final _de = lookupAppLocalizations(const Locale('de'));

const _ahead = DeviceClock.off(offsetSecs: 180);
const _unverified = DeviceClock.unverified();

/// The real Book, with a clock whose checks answer [answers] in order. The
/// first one has run.
Future<void> _pump(
  WidgetTester tester,
  List<DeviceClock> answers, {
  Size size = const Size(400, 800),
  Locale locale = const Locale('en'),
  double textScale = 1,
  double statusBar = 0,
  Stream<List<OrderItem>>? orders,
  IdentityProblem? identityProblem,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  tester.view.padding = FakeViewPadding(top: statusBar);
  addTearDown(tester.view.reset);
  final left = [...answers];
  final clock = DeviceClockNotifier(measure: () async => left.removeAt(0));
  await clock.check();
  final router = GoRouter(
    initialLocation: AppRoute.home,
    routes: [
      GoRoute(path: AppRoute.home, builder: (_, __) => const HomeScreen()),
      GoRoute(
        path: AppRoute.keyManagement,
        builder: (_, __) => const Text('account'),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [
        orderBookProvider.overrideWith(
          (ref) => orders ?? Stream.value(<OrderItem>[]),
        ),
        orderBookNotificationCountProvider.overrideWithValue(0),
        deviceClockProvider.overrideWith((ref) => clock),
        identityProblemProvider.overrideWithValue(identityProblem),
      ],
      child: MaterialApp.router(
        routerConfig: router,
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
      ),
    ),
  );
  await _settle(tester);
}

/// Not pumpAndSettle: the book keeps an animation running.
Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  setUpAll(loadAppFonts);

  test('the title says the direction, and the size in one unit', () {
    expect(deviceClockTitle(_en, 60), 'Your device clock is 1 min ahead');
    expect(deviceClockTitle(_en, -60), 'Your device clock is 1 min behind');
    for (final (secs, amount) in const [
      (6, '6 s'),
      (59, '59 s'),
      (180, '3 min'),
      (3590, '1 h'),
      (6 * 3600, '6 h'),
      (3 * 86400, '3 days'),
    ]) {
      expect(deviceClockTitle(_en, secs), contains(' $amount '));
    }
  });

  for (final (problem, title) in [
    (IdentityProblem.unreadable, _en.identityUnreadableTitle),
    (IdentityProblem.notSaved, _en.identityNotSavedTitle),
  ]) {
    testWidgets('no identity (${problem.name}) comes before a wrong clock and '
        'leads to Account', (tester) async {
      await _pump(
        tester,
        const [_ahead],
        orders: const Stream.empty(),
        identityProblem: problem,
      );

      expect(find.text(title), findsOneWidget);
      expect(find.byType(DeviceClockCard), findsNothing);
      expect(find.text(_en.closeButtonLabel), findsNothing);
      expect(find.text(_en.retry), findsNothing);

      await tester.tap(find.text(_en.identityProblemOpenAccount));
      await _settle(tester);

      expect(find.text('account'), findsOneWidget);
    });
  }

  testWidgets('the identity notice fits a short screen with large text', (
    tester,
  ) async {
    await _pump(
      tester,
      const [DeviceClock.inSync()],
      size: const Size(320, 480),
      locale: const Locale('de'),
      textScale: 2,
      identityProblem: IdentityProblem.notSaved,
    );

    expect(find.byType(IdentityProblemCard), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a right clock leaves the book as it was', (tester) async {
    await _pump(tester, const [DeviceClock.inSync()]);

    expect(find.byType(DeviceClockCard), findsNothing);
  });

  testWidgets('a wrong clock shows before the book loads, with no way to '
      'close it', (tester) async {
    await _pump(tester, const [_ahead], orders: const Stream.empty());

    expect(find.text('Your device clock is 3 min ahead'), findsOneWidget);
    expect(find.text(_en.deviceClockWrongBody), findsOneWidget);
    expect(find.text(_en.closeButtonLabel), findsNothing);
  });

  testWidgets('a clock that could not be checked is not called wrong', (
    tester,
  ) async {
    await _pump(tester, const [_unverified]);

    expect(find.text(_en.deviceClockUnverifiedTitle), findsOneWidget);
    expect(find.text(_en.deviceClockUnverifiedBody), findsOneWidget);
    expect(find.text(_en.deviceClockWrongBody), findsNothing);

    await tester.tap(find.text(_en.closeButtonLabel));
    await _settle(tester);

    expect(find.byType(DeviceClockCard), findsNothing);
  });

  testWidgets('"Retry" measures again and a right clock ends the notice', (
    tester,
  ) async {
    await _pump(tester, const [_unverified, DeviceClock.inSync()]);

    await tester.tap(find.text(_en.retry));
    await _settle(tester);

    expect(find.byType(DeviceClockCard), findsNothing);
  });

  testWidgets('only Android offers its date settings', (tester) async {
    for (final notice in const [_ahead, _unverified]) {
      await _pump(tester, [notice]);

      expect(
        find.text(_en.deviceClockOpenSettings),
        defaultTargetPlatform == TargetPlatform.android
            ? findsOneWidget
            : findsNothing,
        reason: '$notice',
      );
    }
  }, variant: TargetPlatformVariant.all());

  testWidgets('the links are set in the interface font', (tester) async {
    await _pump(tester, const [_ahead]);

    final label = tester.renderObject<RenderParagraph>(find.text(_en.retry));
    expect(label.text.style?.fontFamily, AppFonts.ui);
  });

  testWidgets('at 2x text a phone shows the links without scrolling', (
    tester,
  ) async {
    for (final notice in const [_ahead, _unverified]) {
      await _pump(tester, [notice], textScale: 2);

      expect(find.text(_en.retry).hitTestable(), findsOneWidget);
    }
  });

  testWidgets('fits the book in landscape, with its actions in reach', (
    tester,
  ) async {
    await _pump(
      tester,
      const [_ahead],
      size: const Size(800, 360),
      statusBar: 24,
    );

    expect(tester.takeException(), isNull);
    final action = find.text(_en.retry);
    await tester.ensureVisible(action);
    await tester.pump();
    expect(action.hitTestable(), findsOneWidget);
  });

  for (final notice in const [_ahead, _unverified]) {
    testWidgets('$notice stays readable in landscape at 2x text', (
      tester,
    ) async {
      await _pump(
        tester,
        [notice],
        size: const Size(800, 360),
        textScale: 2,
        statusBar: 24,
      );

      expect(tester.takeException(), isNull);
      expect(find.textContaining('device clock').hitTestable(), findsOneWidget);
      final action = find.text(_en.retry);
      await tester.ensureVisible(action);
      await tester.pump();
      expect(action.hitTestable(), findsOneWidget);
    });
  }

  for (final notice in const [_ahead, _unverified]) {
    for (final height in const [480.0, 568.0, 640.0, 800.0]) {
      testWidgets('$notice fits the book at 320x$height, German, 2x text', (
        tester,
      ) async {
        await _pump(
          tester,
          [notice],
          size: Size(320, height),
          locale: const Locale('de'),
          textScale: 2,
          statusBar: 24,
        );

        expect(tester.takeException(), isNull);
        final action = find.text(_de.retry);
        await tester.ensureVisible(action);
        await tester.pump();
        expect(action.hitTestable(), findsOneWidget);
      });
    }
  }
}
