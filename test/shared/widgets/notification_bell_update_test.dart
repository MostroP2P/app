import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/features/account/providers/backup_reminder_provider.dart';
import 'package:mostro/features/app_update/providers/available_update_provider.dart';
import 'package:mostro/features/notifications/providers/notifications_provider.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/l10n/app_localizations_en.dart';
import 'package:mostro/shared/widgets/notification_bell.dart';
import 'package:mostro/src/rust/api/app_update.dart';

/// specs/007-update-notice §5: the bell keeps its red dot while a newer
/// release is out.

final _en = AppLocalizationsEn();

const _update = AvailableUpdate(version: '2.2.0', installed: '2.1.3');

Future<void> _pump(
  WidgetTester tester, {
  required AvailableUpdate? update,
  int unread = 0,
  bool backup = false,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        availableUpdateProvider.overrideWith((ref) => Stream.value(update)),
        unreadNotificationCountProvider.overrideWith((ref) => unread),
        unreadCriticalAnnouncementProvider.overrideWith((ref) => false),
        backupReminderProvider.overrideWith(
          (ref) => BackupReminderNotifier(initialValue: backup),
        ),
      ],
      child: MaterialApp(
        theme: buildDarkTheme(),
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: Center(child: NotificationBell())),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a newer release lights the bell and names itself', (
    tester,
  ) async {
    await _pump(tester, update: _update);

    expect(
      find.byTooltip(_en.notificationsBellUpdateAvailable),
      findsOneWidget,
    );
  });

  testWidgets('the dot stays over the unread count until the update', (
    tester,
  ) async {
    await _pump(tester, update: _update, unread: 3);

    expect(
      find.byTooltip(_en.notificationsBellUpdateAvailable),
      findsOneWidget,
    );
    expect(find.text('3'), findsNothing);
  });

  testWidgets('the backup reminder is named before the update', (tester) async {
    await _pump(tester, update: _update, backup: true);

    expect(find.byTooltip(_en.notificationsBellBackupActive), findsOneWidget);
  });

  testWidgets('without a newer release the bell counts as before', (
    tester,
  ) async {
    await _pump(tester, update: null, unread: 3);

    expect(find.byTooltip(_en.notificationsBellUnread(3)), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
  });
}
