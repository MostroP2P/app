import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/services/identity_service.dart';
import 'package:mostro/features/migration/providers/first_run_import_provider.dart';
import 'package:mostro/features/migration/screens/migrate_screen.dart';
import 'package:mostro/features/migration/services/first_run_import.dart';
import 'package:mostro/features/walkthrough/providers/first_run_provider.dart';
import 'package:mostro/l10n/app_localizations.dart';

import '../../support/load_app_fonts.dart';

const _book = 'book';
const _walkthrough = 'walkthrough';
const _phrase =
    'abandon abandon abandon abandon abandon abandon '
    'abandon abandon abandon abandon abandon about';

AppLocalizations _en() => lookupAppLocalizations(const Locale('en'));

/// What the fake import was given, and how it answers.
class _FakeImport {
  final List<List<String>> imported = [];
  Object? error;
  Object? completeError;

  /// Ends the first run instead of [completeError], as the app does.
  Future<void> Function()? complete;

  FirstRunImport build(BuildContext _) => FirstRunImport(
    importWords: (words) async {
      imported.add(words);
      if (error case final e?) throw e;
    },
    forgetPrevious: () async {},
    restore: () async {},
    markBackedUp: () async {},
    completeFirstRun: () async {
      if (complete case final complete?) return complete();
      if (completeError case final e?) throw e;
    },
  );
}

/// A first-run flag whose write fails, as a full disk would.
class _UnsavableFirstRun extends FirstRunNotifier {
  _UnsavableFirstRun() : super(initialValue: false);

  @override
  Future<void> markFirstRunComplete() async => throw Exception('disk full');
}

/// [firstRun], when given, drives the app's own first-run redirect.
Future<void> _pump(
  WidgetTester tester,
  _FakeImport fake, {
  FirstRunNotifier? firstRun,
  Locale locale = const Locale('en'),
  Size? size,
  double textScale = 1,
}) async {
  if (size != null) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
  }
  final router = GoRouter(
    initialLocation: AppRoute.migrate,
    redirect:
        firstRun == null
            ? null
            : (_, state) => firstRunRedirect(
              done: firstRun.state.value ?? false,
              location: state.matchedLocation,
            ),
    routes: [
      GoRoute(
        path: AppRoute.home,
        builder: (_, __) => const Scaffold(body: Text(_book)),
      ),
      GoRoute(
        path: AppRoute.walkthrough,
        builder: (_, __) => const Scaffold(body: Text(_walkthrough)),
      ),
      GoRoute(
        path: AppRoute.migrate,
        builder: (_, __) => const MigrateScreen(),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [firstRunImportProvider.overrideWithValue(fake.build)],
      child: MaterialApp.router(
        routerConfig: router,
        theme: buildDarkTheme(),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder:
            (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                disableAnimations: true,
                textScaler: TextScaler.linear(textScale),
              ),
              child: child!,
            ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _enterWords(WidgetTester tester) async {
  final l10n = _en();
  await tester.tap(find.text(l10n.migrateImportButton));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField), _phrase);
  await tester.tap(find.text(l10n.importButtonLabel));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(loadAppFonts);

  // #981: the first run can be unfinished on a device that holds a user.
  testWidgets('a user that cannot be read is replaced only after a yes', (
    tester,
  ) async {
    IdentityService.problem.value = IdentityProblem.unreadable;
    addTearDown(() => IdentityService.problem.value = null);
    final fake = _FakeImport();
    await _pump(tester, fake);
    final l10n = _en();

    await tester.tap(find.text(l10n.migrateImportButton));
    await tester.pumpAndSettle();
    expect(find.text(l10n.replaceUnreadableIdentityBody), findsOneWidget);
    await tester.tap(find.text(l10n.cancel));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsNothing);

    await tester.tap(find.text(l10n.migrateImportButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.continueButtonLabel));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), _phrase);
    await tester.tap(find.text(l10n.importButtonLabel));
    await tester.pumpAndSettle();
    expect(fake.imported, hasLength(1));
  });

  testWidgets('explains the import and the move from the old address', (
    tester,
  ) async {
    await _pump(tester, _FakeImport());
    final l10n = _en();

    expect(find.text(l10n.migrateHeading), findsOneWidget);
    expect(find.text(l10n.migrateBody), findsOneWidget);
    expect(find.text(l10n.migrateOldAddressNote), findsOneWidget);
    expect(find.text(l10n.migrateImportButton), findsOneWidget);
    expect(find.text(l10n.migrateStartFresh), findsOneWidget);
  });

  testWidgets('imports the words and opens Book', (tester) async {
    final fake = _FakeImport();
    await _pump(tester, fake);

    await _enterWords(tester);

    expect(fake.imported, [_phrase.split(' ')]);
    expect(find.text(_book), findsOneWidget);
  });

  testWidgets('a refused phrase stays on the screen and says so', (
    tester,
  ) async {
    final fake = _FakeImport()..error = Exception('InvalidMnemonic');
    await _pump(tester, fake);

    await _enterWords(tester);

    expect(find.text(_book), findsNothing);
    expect(find.text(_en().migrateImportButton), findsOneWidget);
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('a first run left unsaved is told, on Book', (tester) async {
    final fake = _FakeImport()..completeError = Exception('prefs');
    await _pump(tester, fake);

    await _enterWords(tester);

    expect(find.text(_book), findsOneWidget);
    expect(find.text(_en().migrateFirstRunNotSaved), findsOneWidget);
  });

  testWidgets('a first run left unsaved still ends on Book, not the '
      'walkthrough the router would send it back to', (tester) async {
    final firstRun = _UnsavableFirstRun();
    final fake =
        _FakeImport()..complete = firstRun.markFirstRunCompleteForSession;
    await _pump(tester, fake, firstRun: firstRun);

    await _enterWords(tester);

    expect(find.text(_book), findsOneWidget);
    expect(find.text(_walkthrough), findsNothing);
    expect(find.text(_en().migrateFirstRunNotSaved), findsOneWidget);
  });

  testWidgets('fits German at 320 dp and twice the text size', (tester) async {
    await _pump(
      tester,
      _FakeImport(),
      locale: const Locale('de'),
      size: const Size(320, 640),
      textScale: 2,
    );

    expect(tester.takeException(), isNull);
    final de = lookupAppLocalizations(const Locale('de'));
    expect(find.text(de.migrateImportButton), findsOneWidget);
  });

  testWidgets('someone new goes back to the walkthrough', (tester) async {
    await _pump(tester, _FakeImport());

    await tester.tap(find.text(_en().migrateStartFresh));
    await tester.pumpAndSettle();

    expect(find.text(_walkthrough), findsOneWidget);
  });
}
