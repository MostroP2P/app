import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/features/account/providers/backup_reminder_provider.dart';
import 'package:mostro/features/notifications/models/notification_model.dart';
import 'package:mostro/features/notifications/models/notification_view_rules.dart';
import 'package:mostro/features/notifications/providers/notifications_provider.dart';
import 'package:mostro/features/notifications/screens/notifications_screen.dart';
import 'package:mostro/features/notifications/services/announcement_cards.dart';
import 'package:mostro/features/notifications/widgets/system_notification_banner.dart';
import 'package:mostro/features/trades/providers/trade_rows_provider.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/l10n/app_localizations_en.dart';
import 'package:mostro/l10n/app_localizations_es.dart';
import 'package:mostro/shared/widgets/notification_bell.dart';
import 'package:mostro/src/rust/api/types.dart';
import 'package:sembast/sembast_memory.dart';

/// Project announcements in the notification surface
/// (specs/006-announcement-channel §3.4, §6.2): the card picks its locale,
/// paints its level, keeps its link out of the body; the store follows
/// Rust's snapshots; a dismissed `critical` stays; the bell turns red.

const _locales = ['en', 'es', 'fr', 'de', 'it', 'nl', 'pt', 'ca'];

AnnouncementInfo _info({
  String d = 'release-2-1',
  String revision = '1800000000:aa',
  AnnouncementSeverity severity = AnnouncementSeverity.info,
  String? url = 'https://mostro.network/blog/2-1',
  bool read = false,
  bool dismissed = false,
  int createdAt = 1800000000,
}) => AnnouncementInfo(
  address: '38387:ab:$d',
  revision: revision,
  createdAt: createdAt,
  expiration: 1900000000,
  severity: severity,
  texts: [
    for (final l in _locales)
      AnnouncementText(locale: l, title: 'Title $l', body: 'Body $l'),
  ],
  url: url,
  read: read,
  dismissed: dismissed,
);

/// Records what the notifier reports to Rust.
class _RecordingFlags extends AnnouncementFlags {
  final reads = <String>[];
  final dismissals = <String>[];

  @override
  Future<void> read(String address) async => reads.add(address);

  @override
  Future<void> dismiss(String address) async => dismissals.add(address);
}

/// A store whose read can be held open: the initial load still in flight
/// when Rust's first snapshot arrives.
class _HeldStore extends SembastNotificationsStore {
  _HeldStore({required super.factory, required super.path});

  Completer<void>? hold;

  /// Holds the write of an announcement snapshot instead: a load that
  /// finishes while the snapshot is being persisted.
  Completer<void>? holdSave;

  @override
  Future<List<NotificationModel>> loadAll() async {
    final gate = hold;
    if (gate != null) await gate.future;
    return super.loadAll();
  }

  @override
  Future<void> saveAll(List<NotificationModel> notifications) async {
    final gate = holdSave;
    if (gate != null) await gate.future;
    return super.saveAll(notifications);
  }
}

NotificationModel _card(NotificationsNotifier notifier, String id) =>
    notifier.state.singleWhere((n) => n.id == id);

Future<void> _pumpApp(
  WidgetTester tester,
  Widget home, {
  required NotificationsNotifier notifier,
  String locale = 'en',
  bool backupActive = false,
}) async {
  final router = GoRouter(
    initialLocation: AppRoute.notifications,
    routes: [GoRoute(path: AppRoute.notifications, builder: (_, _) => home)],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        notificationsProvider.overrideWith((_) => notifier),
        tradeRowsProvider.overrideWithValue(const AsyncValue.data([])),
        backupReminderProvider.overrideWith(
          (_) => BackupReminderNotifier(initialValue: backupActive),
        ),
      ],
      child: MaterialApp.router(
        theme: buildDarkTheme(),
        locale: Locale(locale),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pump();
}

void main() {
  group('NotificationModel.announcement', () {
    test('picks the copy of the locale on screen, English as fallback', () {
      // Arrange
      final card = NotificationModel.announcement(_info());

      // Act / Assert
      expect(card.resolvedTitle(AppLocalizationsEs()), 'Title es');
      expect(card.resolvedMessage(AppLocalizationsEs()), 'Body es');
      expect(card.resolvedTitle(AppLocalizationsEn()), 'Title en');
      // The stored fallback is English.
      expect(card.title, 'Title en');
      expect(card.message, 'Body en');
    });

    test('is keyed by its address and carries its revision and link', () {
      final card = NotificationModel.announcement(
        _info(revision: '1800000000:cafe'),
      );

      expect(card.id, '38387:ab:release-2-1');
      expect(card.isAnnouncement, isTrue);
      expect(card.announcementRevision, '1800000000:cafe');
      expect(card.announcementUrl, 'https://mostro.network/blog/2-1');
      expect(card.type, NotificationType.system);
      expect(card.timestamp.millisecondsSinceEpoch ~/ 1000, 1800000000);
      // Its stored keys are markers, not rows to show.
      expect(card.resolvedDetail(AppLocalizationsEn()), isEmpty);
    });

    test('a level this build does not know paints as warning', () {
      final card = NotificationModel.fromJson({
        ...NotificationModel.announcement(_info()).toJson(),
        'detail': {'announcement': '1:a', 'severity': 'emergency'},
      });

      expect(card.announcementSeverity, AnnouncementSeverity.warning);
      expect(card.isCriticalAnnouncement, isFalse);
    });

    test('each level has its own label', () {
      final l10n = AppLocalizationsEn();
      String label(AnnouncementSeverity s) =>
          NotificationModel.announcement(
            _info(severity: s),
          ).announcementLevelLabel(l10n)!;

      expect(label(AnnouncementSeverity.info), 'Announcement');
      expect(label(AnnouncementSeverity.warning), 'Notice');
      expect(label(AnnouncementSeverity.critical), 'Security update');
      expect(
        NotificationModel.backupReminder().announcementLevelLabel(l10n),
        isNull,
      );
    });

    test('survives a round trip through the store', () {
      final card = NotificationModel.announcement(
        _info(severity: AnnouncementSeverity.critical, read: true),
      );

      final back = NotificationModel.fromJson(card.toJson());

      expect(back.isCriticalAnnouncement, isTrue);
      expect(back.isRead, isTrue);
      expect(back.resolvedTitle(AppLocalizationsEs()), 'Title es');
    });
  });

  group('announcementCards', () {
    test('a dismissed critical keeps its card; the other levels lose it', () {
      final cards = announcementCards([
        _info(d: 'a', dismissed: true),
        _info(d: 'b', dismissed: true, severity: AnnouncementSeverity.warning),
        _info(d: 'c', dismissed: true, severity: AnnouncementSeverity.critical),
        _info(d: 'd'),
      ]);

      expect(cards.map((c) => c.id), ['38387:ab:c', '38387:ab:d']);
    });
  });

  group('AnnouncementCards', () {
    test('drops a cache read that a stream snapshot overtook', () async {
      // Arrange: the startup read is still in flight when the stream hands
      // over a newer snapshot, with an announcement the read never saw.
      final notifier = NotificationsNotifier();
      final cards = AnnouncementCards(notifications: () => notifier);
      final read = Completer<List<AnnouncementInfo>>();
      final cached = cards.readCache(() => read.future);

      // Act
      await cards.onChanged([_info(d: 'old'), _info(d: 'new')]);
      read.complete([_info(d: 'old')]);
      await cached;

      // Assert
      expect(notifier.state.map((n) => n.id).toSet(), {
        '38387:ab:old',
        '38387:ab:new',
      });
    });

    test('applies a cache read when the stream stayed quiet', () async {
      final notifier = NotificationsNotifier();
      final cards = AnnouncementCards(notifications: () => notifier);

      await cards.readCache(() async => [_info(d: 'cached')]);

      expect(notifier.state.map((n) => n.id), ['38387:ab:cached']);
    });
  });

  group('NotificationsNotifier.reconcileAnnouncements', () {
    test(
      'a new address is added, a gone one removed, others untouched',
      () async {
        // Arrange
        final notifier = NotificationsNotifier();
        await notifier.add(NotificationModel.backupReminder());
        await notifier.reconcileAnnouncements(
          announcementCards([_info(d: 'a')]),
        );
        expect(notifier.state.map((n) => n.id), contains('38387:ab:a'));

        // Act: Rust now lists b only.
        await notifier.reconcileAnnouncements(
          announcementCards([_info(d: 'b')]),
        );

        // Assert
        final ids = notifier.state.map((n) => n.id).toList();
        expect(ids, contains('38387:ab:b'));
        expect(ids, isNot(contains('38387:ab:a')));
        expect(notifier.state.where((n) => !n.isAnnouncement), hasLength(1));
      },
    );

    test('a correction replaces the card and is unread again', () async {
      // Arrange
      final notifier = NotificationsNotifier();
      await notifier.reconcileAnnouncements(
        announcementCards([_info(revision: '1:a', read: true)]),
      );
      expect(_card(notifier, '38387:ab:release-2-1').isRead, isTrue);

      // Act
      await notifier.reconcileAnnouncements(
        announcementCards([_info(revision: '2:b')]),
      );

      // Assert
      final card = _card(notifier, '38387:ab:release-2-1');
      expect(card.announcementRevision, '2:b');
      expect(card.isRead, isFalse);
    });

    test('the same revision keeps the card, and Rust read flag wins', () async {
      final notifier = NotificationsNotifier();
      await notifier.reconcileAnnouncements(announcementCards([_info()]));
      expect(_card(notifier, '38387:ab:release-2-1').isRead, isFalse);

      await notifier.reconcileAnnouncements(
        announcementCards([_info(read: true)]),
      );

      expect(_card(notifier, '38387:ab:release-2-1').isRead, isTrue);
      expect(notifier.state, hasLength(1));
    });
  });

  group('read and dismiss reach Rust', () {
    test('reading an announcement reports it', () async {
      final flags = _RecordingFlags();
      final notifier = NotificationsNotifier(announcementFlags: flags);
      await notifier.reconcileAnnouncements(announcementCards([_info()]));

      await notifier.markAsRead('38387:ab:release-2-1');

      expect(flags.reads, ['38387:ab:release-2-1']);
    });

    test('swiping a non-critical removes it and reports the dismiss', () async {
      final flags = _RecordingFlags();
      final notifier = NotificationsNotifier(announcementFlags: flags);
      await notifier.reconcileAnnouncements(announcementCards([_info()]));

      await notifier.delete('38387:ab:release-2-1');

      expect(notifier.state, isEmpty);
      expect(flags.dismissals, ['38387:ab:release-2-1']);
    });

    test(
      'swiping a critical keeps it, read, and reports the dismiss',
      () async {
        final flags = _RecordingFlags();
        final notifier = NotificationsNotifier(announcementFlags: flags);
        await notifier.reconcileAnnouncements(
          announcementCards([_info(severity: AnnouncementSeverity.critical)]),
        );

        await notifier.delete('38387:ab:release-2-1');

        expect(_card(notifier, '38387:ab:release-2-1').isRead, isTrue);
        expect(flags.dismissals, ['38387:ab:release-2-1']);
      },
    );

    test(
      'clearing the list keeps a critical, read, and dismisses all',
      () async {
        final flags = _RecordingFlags();
        final notifier = NotificationsNotifier(announcementFlags: flags);
        await notifier.add(NotificationModel.backupReminder());
        await notifier.reconcileAnnouncements(
          announcementCards([
            _info(d: 'c', severity: AnnouncementSeverity.critical),
            _info(d: 'i'),
          ]),
        );

        await notifier.deleteAll();

        expect(notifier.state.map((n) => n.id), ['38387:ab:c']);
        expect(notifier.state.single.isRead, isTrue);
        expect(flags.dismissals, unorderedEquals(['38387:ab:c', '38387:ab:i']));
      },
    );
  });

  group('sectionNotices', () {
    test('a critical announcement sits above a newer notice', () {
      final critical = NotificationModel.announcement(
        _info(d: 'c', severity: AnnouncementSeverity.critical, createdAt: 100),
      );
      final newer = NotificationModel.announcement(
        _info(d: 'i', createdAt: 200),
      );

      final sections = sectionNotices([
        newer,
        critical,
      ], needsAction: (_) => false);

      expect(sections.critical.map((e) => e.notification.id), ['38387:ab:c']);
      expect(
        sections.recent.map((e) => (e as NoticeSystemEntry).notification.id),
        ['38387:ab:i'],
      );
    });

    test('a critical announcement sits above a trade that needs action', () {
      // Arrange: a trade whose next step is the user's, and an older critical.
      final trade = NotificationModel.tradeStatus(
        orderId: 'o1',
        status: 'active',
        at: DateTime.utc(2030, 1, 1),
      );
      final critical = NotificationModel.announcement(
        _info(d: 'c', severity: AnnouncementSeverity.critical, createdAt: 100),
      );

      // Act
      final sections = sectionNotices([
        trade,
        critical,
      ], needsAction: (id) => id == 'o1');

      // Assert: the trade is pinned, and the critical is in its own section
      // above it — not sorted into `recent` under the pinned trade.
      expect(sections.critical.map((e) => e.notification.id), ['38387:ab:c']);
      expect(sections.needsAction.map((e) => e.orderId), ['o1']);
      expect(sections.recent, isEmpty);
    });
  });

  group('hydration', () {
    test(
      'a card Rust no longer lists is not brought back by a load in flight',
      () async {
        // Arrange: a persisted card from a previous run, and a load that is
        // still reading when Rust's first snapshot (now empty) arrives.
        final store = _HeldStore(
          factory: newDatabaseFactoryMemory(),
          path: 'announce-${DateTime.now().microsecondsSinceEpoch}.db',
        );
        await store.save(NotificationModel.announcement(_info(d: 'old')));
        final notifier = NotificationsNotifier(store: store);
        store.hold = Completer<void>();
        final load = notifier.loadInitialData();
        await Future<void>.delayed(Duration.zero);

        // Act
        await notifier.reconcileAnnouncements(announcementCards(const []));
        store.hold!.complete();
        await load;

        // Assert: neither on screen nor in the store.
        expect(notifier.state, isEmpty);
        expect(await store.loadAll(), isEmpty);
      },
    );

    test(
      'a load that lands while a snapshot is being persisted keeps its notices',
      () async {
        // Arrange: a persisted trade notice, and Rust's snapshot caught
        // mid-write when the initial load answers.
        final store = _HeldStore(
          factory: newDatabaseFactoryMemory(),
          path: 'announce-${DateTime.now().microsecondsSinceEpoch}.db',
        );
        final trade = NotificationModel.tradeStatus(
          orderId: 'o1',
          status: 'active',
          at: DateTime.utc(2030, 1, 1),
        );
        await store.save(trade);
        final notifier = NotificationsNotifier(store: store);
        store.holdSave = Completer<void>();
        final reconcile = notifier.reconcileAnnouncements(
          announcementCards([_info(d: 'new')]),
        );
        await Future<void>.delayed(Duration.zero);

        // Act: the hydration completes first, then the write.
        await notifier.loadInitialData();
        expect(notifier.state.map((n) => n.id), [trade.id]);
        store.holdSave!.complete();
        await reconcile;

        // Assert: the trade notice survived the snapshot's commit.
        expect(notifier.state.map((n) => n.id).toSet(), {
          trade.id,
          '38387:ab:new',
        });
      },
    );
  });

  group('identity change', () {
    test('keeps the announcements, which are the device\'s', () async {
      // Arrange: a project notice and a notice of the user who is leaving.
      final store = SembastNotificationsStore(
        factory: newDatabaseFactoryMemory(),
        path: 'announce-${DateTime.now().microsecondsSinceEpoch}.db',
      );
      final notifier = NotificationsNotifier(store: store);
      await notifier.reconcileAnnouncements(
        announcementCards([_info(severity: AnnouncementSeverity.critical)]),
      );
      await notifier.add(
        NotificationModel.tradeStatus(
          orderId: 'o1',
          status: 'active',
          at: DateTime.utc(2030, 1, 1),
        ),
      );

      // Act
      await notifier.wipeForIdentityChange();

      // Assert: on screen and in the store the next launch reads.
      expect(notifier.state.map((n) => n.id), ['38387:ab:release-2-1']);
      expect((await store.loadAll()).map((n) => n.id), [
        '38387:ab:release-2-1',
      ]);
    });
  });

  group('delayed dismissal', () {
    test('skips a correction that replaced the swiped revision', () async {
      // Arrange: the user swiped revision 1; a correction arrived while the
      // Undo snack bar was open.
      final flags = _RecordingFlags();
      final notifier = NotificationsNotifier(announcementFlags: flags);
      await notifier.reconcileAnnouncements(
        announcementCards([_info(revision: '1800000000:aa')]),
      );
      await notifier.reconcileAnnouncements(
        announcementCards([_info(revision: '1800000100:bb')]),
      );

      // Act
      await notifier.delete(
        '38387:ab:release-2-1',
        announcementRevision: '1800000000:aa',
      );

      // Assert: the correction is still listed, unread, and Rust heard nothing.
      final card = _card(notifier, '38387:ab:release-2-1');
      expect(card.announcementRevision, '1800000100:bb');
      expect(card.isRead, isFalse);
      expect(flags.dismissals, isEmpty);
    });

    test(
      'dismisses the revision that was swiped when it is still current',
      () async {
        final flags = _RecordingFlags();
        final notifier = NotificationsNotifier(announcementFlags: flags);
        await notifier.reconcileAnnouncements(
          announcementCards([_info(revision: '1800000000:aa')]),
        );

        await notifier.delete(
          '38387:ab:release-2-1',
          announcementRevision: '1800000000:aa',
        );

        expect(notifier.state, isEmpty);
        expect(flags.dismissals, ['38387:ab:release-2-1']);
      },
    );
  });

  group('SystemNotificationBanner', () {
    testWidgets('shows the level, the locale copy and the link', (
      tester,
    ) async {
      // Arrange
      final notifier = NotificationsNotifier();
      await notifier.reconcileAnnouncements(
        announcementCards([_info(severity: AnnouncementSeverity.critical)]),
      );
      var opened = 0;

      // Act
      await _pumpApp(
        tester,
        Scaffold(
          body: SystemNotificationBanner(
            notification: notifier.state.single,
            onOpenLink: () => opened++,
          ),
        ),
        notifier: notifier,
        locale: 'es',
      );

      // Assert
      expect(find.text('ACTUALIZACIÓN DE SEGURIDAD'), findsOneWidget);
      expect(find.text('Title es'), findsOneWidget);
      expect(find.textContaining('Body es'), findsOneWidget);
      expect(find.byIcon(Icons.shield_outlined), findsOneWidget);
      await tester.tap(find.text('Abrir enlace'));
      expect(opened, 1);
    });

    testWidgets('shows the Catalan copy to a Catalan reader', (tester) async {
      // Arrange
      final notifier = NotificationsNotifier();
      await notifier.reconcileAnnouncements(announcementCards([_info()]));

      // Act
      await _pumpApp(
        tester,
        Scaffold(
          body: SystemNotificationBanner(
            notification: notifier.state.single,
            onOpenLink: () {},
          ),
        ),
        notifier: notifier,
        locale: 'ca',
      );

      // Assert
      expect(find.text('Title ca'), findsOneWidget);
      expect(find.textContaining('Body ca'), findsOneWidget);
      expect(find.text('Title en'), findsNothing);
    });

    testWidgets('the link is a labelled button of at least 48 dp', (
      tester,
    ) async {
      final notifier = NotificationsNotifier();
      await notifier.reconcileAnnouncements(announcementCards([_info()]));

      await _pumpApp(
        tester,
        Scaffold(
          body: SystemNotificationBanner(
            notification: notifier.state.single,
            onOpenLink: () {},
          ),
        ),
        notifier: notifier,
      );

      final link = find.bySemanticsLabel('Open link');
      expect(link, findsOneWidget);
      final node = tester.getSemantics(link);
      expect(
        node,
        isSemantics(
          isButton: true,
          hasEnabledState: true,
          isEnabled: true,
          hasTapAction: true,
        ),
      );
      expect(node.rect.height, greaterThanOrEqualTo(48));
      expect(node.rect.width, greaterThanOrEqualTo(48));
    });

    testWidgets('a plain system notice keeps its amber and no link', (
      tester,
    ) async {
      final notifier = NotificationsNotifier();
      await notifier.add(NotificationModel.backupReminder());

      await _pumpApp(
        tester,
        Scaffold(
          body: SystemNotificationBanner(notification: notifier.state.single),
        ),
        notifier: notifier,
      );

      expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
      expect(find.text('Open link'), findsNothing);
      expect(find.byIcon(Icons.open_in_new_rounded), findsNothing);
    });
  });

  group('NotificationsScreen', () {
    testWidgets('tapping an announcement reads it and opens nothing', (
      tester,
    ) async {
      final flags = _RecordingFlags();
      final notifier = NotificationsNotifier(announcementFlags: flags);
      await notifier.reconcileAnnouncements(announcementCards([_info()]));
      await _pumpApp(tester, const NotificationsScreen(), notifier: notifier);

      await tester.tap(find.text('Title en'));
      await tester.pump();

      expect(_card(notifier, '38387:ab:release-2-1').isRead, isTrue);
      expect(flags.reads, ['38387:ab:release-2-1']);
      expect(find.byType(SnackBar), findsNothing);
    });
  });

  group('NotificationBell', () {
    testWidgets('an unread critical turns the dot red', (tester) async {
      final notifier = NotificationsNotifier();
      await notifier.reconcileAnnouncements(
        announcementCards([_info(severity: AnnouncementSeverity.critical)]),
      );

      await _pumpApp(
        tester,
        const Scaffold(body: NotificationBell()),
        notifier: notifier,
      );

      expect(
        find.bySemanticsLabel('Notifications, a security update is unread'),
        findsOneWidget,
      );
      // No count badge: the red dot is the whole signal.
      expect(find.text('1'), findsNothing);
    });

    testWidgets('an unread critical outranks the backup reminder', (
      tester,
    ) async {
      final notifier = NotificationsNotifier();
      await notifier.reconcileAnnouncements(
        announcementCards([_info(severity: AnnouncementSeverity.critical)]),
      );

      await _pumpApp(
        tester,
        const Scaffold(body: NotificationBell()),
        notifier: notifier,
        backupActive: true,
      );

      expect(
        find.bySemanticsLabel('Notifications, a security update is unread'),
        findsOneWidget,
      );
    });

    testWidgets('an unread info announcement counts like any notice', (
      tester,
    ) async {
      final notifier = NotificationsNotifier();
      await notifier.reconcileAnnouncements(announcementCards([_info()]));

      await _pumpApp(
        tester,
        const Scaffold(body: NotificationBell()),
        notifier: notifier,
      );

      expect(find.text('1'), findsOneWidget);
    });
  });
}
