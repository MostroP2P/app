import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/install_source.dart';
import 'package:mostro/features/account/providers/backup_reminder_provider.dart';
import 'package:mostro/features/app_update/providers/available_update_provider.dart';
import 'package:mostro/features/app_update/widgets/update_dialog.dart';
import 'package:mostro/shared/widgets/mostro_modal.dart';
import 'package:mostro/features/notifications/models/notification_model.dart';
import 'package:mostro/features/notifications/providers/notifications_provider.dart';
import 'package:mostro/features/notifications/screens/notifications_screen.dart';
import 'package:mostro/features/trades/providers/trade_rows_provider.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/l10n/app_localizations_en.dart';
import 'package:mostro/src/rust/api/app_update.dart';

/// specs/007-update-notice §5: the fixed banner in Notifications and the
/// dialog it opens.

final _en = AppLocalizationsEn();

const _banner = ValueKey('update-banner');

AvailableUpdate _update({AndroidAbi? abi = AndroidAbi.arm64V8A}) =>
    AvailableUpdate(version: '2.2.0', installed: '2.1.3', androidAbi: abi);

Widget _app(
  Widget home, {
  Locale locale = const Locale('en'),
  double textScale = 1,
}) => MaterialApp(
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
  home: home,
);

Future<NotificationsNotifier> _pumpScreen(
  WidgetTester tester, {
  required AvailableUpdate? update,
  bool backup = false,
  String? installer,
  List<NotificationModel> notices = const [],
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  final notifier = NotificationsNotifier();
  for (final n in notices) {
    await notifier.add(n);
  }
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        notificationsProvider.overrideWith((_) => notifier),
        tradeRowsProvider.overrideWithValue(const AsyncValue.data([])),
        backupReminderProvider.overrideWith(
          (_) => BackupReminderNotifier(initialValue: backup),
        ),
        availableUpdateProvider.overrideWith((ref) => Stream.value(update)),
        installerPackageProvider.overrideWith((ref) => installer),
      ],
      child: _app(
        const NotificationsScreen(),
        locale: locale,
        textScale: textScale,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return notifier;
}

void main() {
  group('the banner', () {
    testWidgets('names the release that is out', (tester) async {
      await _pumpScreen(tester, update: _update());

      expect(find.byKey(_banner), findsOneWidget);
      expect(find.text(_en.updateBannerTitle('2.2.0')), findsOneWidget);
    });

    testWidgets('is absent when this build is the latest', (tester) async {
      await _pumpScreen(tester, update: null);

      expect(find.byKey(_banner), findsNothing);
      expect(find.text(_en.noNotifications), findsOneWidget);
    });

    testWidgets('sits under the backup reminder when both show', (
      tester,
    ) async {
      await _pumpScreen(tester, update: _update(), backup: true);

      final backup = tester.getTopLeft(find.text(_en.youMustBackUpYourAccount));
      final update = tester.getTopLeft(find.byKey(_banner));
      expect(backup.dy, lessThan(update.dy));
    });

    testWidgets('comes before every notification', (tester) async {
      await _pumpScreen(
        tester,
        update: _update(),
        notices: [
          NotificationModel.tradeStatus(
            orderId: 'd5f425ca-1111-4c3d-8e9f-0a1b2c3d99b5',
            status: 'canceled',
            at: DateTime.utc(2026, 1, 1),
          ),
        ],
      );

      final update = tester.getTopLeft(find.byKey(_banner));
      final card = tester.getTopLeft(find.byType(Dismissible).first);
      expect(update.dy, lessThan(card.dy));
    });

    testWidgets('cannot be swiped away or cleared', (tester) async {
      final notifier = await _pumpScreen(tester, update: _update());

      await tester.drag(find.byKey(_banner), const Offset(-600, 0));
      await tester.pumpAndSettle();
      await notifier.deleteAll();
      await tester.pumpAndSettle();

      expect(find.byKey(_banner), findsOneWidget);
    });
  });

  group('tapping the banner', () {
    testWidgets('offers Zapstore first to an app Zapstore installed', (
      tester,
    ) async {
      await _pumpScreen(tester, update: _update(), installer: zapstorePackage);

      await tester.tap(find.byKey(_banner));
      await tester.pumpAndSettle();

      expect(find.text(_en.updateDialogTitle('2.2.0')), findsOneWidget);
      expect(find.text(_en.updateDialogBody('2.1.3')), findsOneWidget);
      expect(find.text(_en.updateOpenZapstore), findsOneWidget);
      expect(find.text(_en.updateOpenReleasePage), findsOneWidget);
      expect(find.text(_en.updateDownloadApk), findsNothing);
    });

    testWidgets('offers the APK first to any other Android install', (
      tester,
    ) async {
      await _pumpScreen(tester, update: _update());

      await tester.tap(find.byKey(_banner));
      await tester.pumpAndSettle();

      expect(find.text(_en.updateDownloadApk), findsOneWidget);
      expect(find.text(_en.updateOpenReleasePage), findsOneWidget);
      expect(find.text(_en.updateOpenZapstore), findsOneWidget);
    });

    testWidgets('offers only the release page off Android', (tester) async {
      await _pumpScreen(tester, update: _update(abi: null));

      await tester.tap(find.byKey(_banner));
      await tester.pumpAndSettle();

      expect(find.text(_en.updateOpenReleasePage), findsOneWidget);
      expect(find.text(_en.updateDownloadApk), findsNothing);
      expect(find.text(_en.updateOpenZapstore), findsNothing);
    });
  });

  testWidgets('the banner is one labelled button to a screen reader', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await _pumpScreen(tester, update: _update());

    expect(
      tester.getSemantics(find.byKey(_banner)),
      matchesSemantics(
        label: '${_en.updateBannerTitle('2.2.0')}. ${_en.updateBannerSubtitle}',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('the banners and the dialog fit in German at 2x text, 320 dp', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await _pumpScreen(
      tester,
      update: _update(),
      backup: true,
      locale: const Locale('de'),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);

    // At this size the list scrolls: the update sits under the reminder.
    await tester.ensureVisible(find.byKey(_banner));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(_banner));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(MostroDialog), findsOneWidget);
  });

  group('the dialog', () {
    Future<List<Uri>> pumpDialog(
      WidgetTester tester, {
      required bool opens,
    }) async {
      final opened = <Uri>[];
      await tester.pumpWidget(
        _app(
          Scaffold(
            body: Builder(
              builder:
                  (context) => TextButton(
                    onPressed:
                        () => showUpdateDialog(
                          context: context,
                          update: _update(),
                          installer: null,
                          open: (url) async {
                            opened.add(url);
                            return opens;
                          },
                        ),
                    child: const Text('open'),
                  ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      return opened;
    }

    testWidgets('opens the APK of this build and closes', (tester) async {
      final opened = await pumpDialog(tester, opens: true);

      await tester.tap(find.text(_en.updateDownloadApk));
      await tester.pumpAndSettle();

      expect(opened, [
        Uri.parse(
          'https://github.com/MostroP2P/app/releases/download/v2.2.0/'
          'mostro-v2.2.0-arm64-v8a.apk',
        ),
      ]);
      expect(find.text(_en.updateDialogTitle('2.2.0')), findsNothing);
    });

    testWidgets('"Not now" closes it and opens nothing', (tester) async {
      final opened = await pumpDialog(tester, opens: true);

      await tester.tap(find.text(_en.updateNotNow));
      await tester.pumpAndSettle();

      expect(opened, isEmpty);
      expect(find.text(_en.updateDialogTitle('2.2.0')), findsNothing);
    });

    testWidgets('opens the release page from its link', (tester) async {
      final opened = await pumpDialog(tester, opens: true);

      await tester.tap(find.text(_en.updateOpenReleasePage));
      await tester.pumpAndSettle();

      expect(opened, [
        Uri.parse('https://github.com/MostroP2P/app/releases/tag/v2.2.0'),
      ]);
    });

    testWidgets('says so when the link cannot be opened', (tester) async {
      await pumpDialog(tester, opens: false);

      await tester.tap(find.text(_en.updateDownloadApk));
      await tester.pumpAndSettle();

      expect(find.text(_en.updateLinkFailed), findsOneWidget);
    });
  });
}
