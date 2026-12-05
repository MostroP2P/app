import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/features/home/providers/home_order_providers.dart';
import 'package:mostro/features/home/screens/home_screen.dart';
import 'package:mostro/features/migration/models/web_origin.dart';
import 'package:mostro/features/migration/providers/move_banner_provider.dart';
import 'package:mostro/features/trades/providers/trades_providers.dart';
import 'package:mostro/l10n/app_localizations.dart';

import '../../support/load_app_fonts.dart';

final _de = lookupAppLocalizations(const Locale('de'));

class _FixedBanner extends MoveBannerNotifier {
  _FixedBanner(bool shown) : super(onOldOrigin: false) {
    state = shown;
  }

  @override
  Future<void> snooze() async => state = false;
}

/// The real Book on the old web address, in German at 2x text: the banner
/// shares the book's fixed header with the app bar, the tabs and the filter
/// row (#958).
Future<void> _pump(
  WidgetTester tester, {
  required Size size,
  bool banner = true,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: AppRoute.home,
    routes: [
      GoRoute(path: AppRoute.home, builder: (_, __) => const HomeScreen()),
      GoRoute(
        path: AppRoute.moveAccount,
        builder: (_, __) => const Scaffold(body: Text('move screen')),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      // A fresh scope per pump: a reused one keeps the notifier it created
      // first, whatever `banner` the next pump asks for.
      key: UniqueKey(),
      overrides: [
        orderBookProvider.overrideWith((ref) => Stream.value(<OrderItem>[])),
        orderBookNotificationCountProvider.overrideWithValue(0),
        onOldWebOriginProvider.overrideWithValue(true),
        moveBannerProvider.overrideWith((ref) => _FixedBanner(banner)),
      ],
      child: MaterialApp.router(
        routerConfig: router,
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
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

/// The first line of every exception the last frames reported.
List<String> _exceptions(WidgetTester tester) {
  final all = <String>[];
  for (Object? e; (e = tester.takeException()) != null;) {
    all.add(e.toString().split('\n').first);
  }
  return all;
}

void main() {
  setUpAll(loadAppFonts);

  for (final height in const [480.0, 568.0, 640.0, 800.0]) {
    testWidgets('fits the book at 320x$height, German, 2x text', (
      tester,
    ) async {
      await _pump(tester, size: Size(320, height));

      expect(_exceptions(tester), isEmpty);
    });
  }

  testWidgets('shows on a tall enough screen, with both actions on it', (
    tester,
  ) async {
    await _pump(tester, size: const Size(320, 800));

    expect(find.text(_de.moveBannerTitle), findsOneWidget);
    for (final action in [_de.moveBannerNotNow, _de.moveBannerAction]) {
      final rect = tester.getRect(find.text(action));
      expect(rect.bottom, lessThanOrEqualTo(800), reason: action);
    }
  });

  testWidgets('"Nicht jetzt" is tappable there and hides it', (tester) async {
    await _pump(tester, size: const Size(320, 800));

    await tester.tap(find.text(_de.moveBannerNotNow));
    // Not pumpAndSettle: the book keeps an animation running.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text(_de.moveBannerTitle), findsNothing);
  });

  testWidgets('its action is tappable there and leads to the move', (
    tester,
  ) async {
    await _pump(tester, size: const Size(320, 800));

    await tester.tap(find.text(_de.moveBannerAction));
    await tester.pumpAndSettle();

    expect(find.text('move screen'), findsOneWidget);
  });

  testWidgets('is left out where the book cannot hold it, and makes nothing '
      'worse', (tester) async {
    // At 320x360 and 2x text the book's own header already overflows, banner
    // or not: that is the book's, not the banner's. The banner must not add
    // to it. The first pump of a test lays out differently from the later
    // ones, so it only warms up, and the two compared are both later pumps.
    await _pump(tester, size: const Size(320, 360), banner: false);
    _exceptions(tester);

    await _pump(tester, size: const Size(320, 360));
    final scope = ProviderScope.containerOf(
      tester.element(find.byType(HomeScreen)),
    );
    expect(scope.read(moveBannerProvider), isTrue, reason: 'banner is on');
    expect(find.text(_de.moveBannerTitle), findsNothing);
    final withBanner = _exceptions(tester);
    await _pump(tester, size: const Size(320, 360), banner: false);

    expect(withBanner, _exceptions(tester));
  });
}
