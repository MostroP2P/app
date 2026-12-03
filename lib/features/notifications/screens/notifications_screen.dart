import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:mostro/core/activity_palette.dart';
import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/src/rust/api/app_update.dart' show AvailableUpdate;
import 'package:mostro/features/account/providers/backup_reminder_provider.dart';
import 'package:mostro/features/app_update/providers/available_update_provider.dart';
import 'package:mostro/features/app_update/widgets/update_dialog.dart';
import 'package:mostro/features/notifications/models/notification_model.dart';
import 'package:mostro/features/notifications/models/notification_view_rules.dart';
import 'package:mostro/features/notifications/providers/notifications_provider.dart';
import 'package:mostro/features/notifications/widgets/bond_slashed_dialog.dart';
import 'package:mostro/features/notifications/widgets/notification_group_card.dart';
import 'package:mostro/features/notifications/widgets/other_node_switch_dialog.dart';
import 'package:mostro/features/notifications/widgets/system_notification_banner.dart';
import 'package:mostro/features/cashu/seller_funding_route.dart';
import 'package:mostro/features/settings/providers/escrow_mode_provider.dart';
import 'package:mostro/features/settings/services/node_switch.dart';
import 'package:mostro/features/trades/providers/trade_rows_provider.dart';
import 'package:mostro/shared/widgets/redesign_app_bar.dart';
import 'package:url_launcher/url_launcher.dart';

/// Notifications screen — Route `/notifications`.
///
/// One list (issue #610): trade-related notifications are grouped by order
/// id into collapsible group cards (latest event in full, earlier events
/// expandable), and notices that belong to no trade sit among them by time.
/// Trades whose next step is the user's right now are pinned above the rest,
/// under their own header.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  /// Notices swiped away whose snack bar is still open: hidden at once, so
  /// the dismissed card leaves the tree, and deleted only if not undone.
  final Set<String> _hidden = {};

  /// Set while a switch to another node's trade is offered or running, so
  /// a second tap cannot open a second dialog.
  bool _switching = false;

  @override
  Widget build(BuildContext context) {
    final backupActive = ref.watch(backupReminderProvider);
    final update = ref.watch(availableUpdateProvider).valueOrNull;
    final notifications = ref.watch(notificationsProvider);
    final book = OrderBookPalette.of(context);

    return Scaffold(
      backgroundColor: book.bg,
      appBar: redesignAppBar(
        context,
        title: AppLocalizations.of(context).notificationsScreenTitle,
        onBack:
            () => context.canPop() ? context.pop() : context.go(AppRoute.home),
        actions: [
          PopupMenuButton<_MenuAction>(
            icon: Icon(Icons.more_vert, color: book.textSecondary),
            onSelected: (action) {
              switch (action) {
                case _MenuAction.markAllRead:
                  ref.read(notificationsProvider.notifier).markAllAsRead();
                case _MenuAction.clearAll:
                  ref.read(notificationsProvider.notifier).deleteAll();
              }
            },
            itemBuilder:
                (context) => [
                  PopupMenuItem(
                    value: _MenuAction.markAllRead,
                    child: Text(
                      AppLocalizations.of(context).markAllAsReadMenuItem,
                    ),
                  ),
                  PopupMenuItem(
                    value: _MenuAction.clearAll,
                    child: Text(AppLocalizations.of(context).clearAllMenuItem),
                  ),
                ],
          ),
          // The menu's IconButton pads itself by 8 (redesignAppBar).
          const SizedBox(width: redesignSidePadding - 8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // Full refresh wired in Phase 5 with Sembast persistence.
        },
        child: _buildBody(
          context: context,
          backupActive: backupActive,
          update: update,
          notifications: notifications,
        ),
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required bool backupActive,
    required AvailableUpdate? update,
    required List<NotificationModel> notifications,
  }) {
    final visible = [
      for (final n in notifications)
        if (!_hidden.contains(n.id)) n,
    ];
    final hasContent = backupActive || update != null || visible.isNotEmpty;

    if (!hasContent) {
      return const _EmptyState();
    }

    // The trades as My Trades sees them: the header of each group, and
    // whether its next step is the user's. Until they load, every group
    // shows its short id and nothing is pinned.
    final rows = ref.watch(tradeRowsProvider).valueOrNull ?? const <TradeRow>[];
    final rowsById = {for (final r in rows) r.orderId: r};
    final sections = sectionNotices(
      visible,
      needsAction: (id) => rowsById[id]?.state.needsAction ?? false,
    );
    final pinned = sections.needsAction.isNotEmpty;

    Widget entryCard(NoticeEntry entry) => switch (entry) {
      // Keyed by trade so an expanded card stays expanded when it moves.
      NoticeGroupEntry(:final events) => _Swipeable(
        key: ValueKey(
          'group-${events.first.orderId ?? events.first.disputeId}',
        ),
        onDismissed: () => _dismiss(events),
        child: NotificationGroupCard(
          notifications: events,
          tradeRow: rowsById[events.first.orderId],
          isDisputeGroup: events.first.orderId == null,
          onTapNotification: (n) => _handleTap(context, n),
          onGoToTrade: () => _goToTrade(context, events),
          onOtherNode: _openOnItsNode,
        ),
      ),
      NoticeSystemEntry(:final notification) => _Swipeable(
        key: ValueKey('notice-${notification.id}'),
        onDismissed: () => _dismiss([notification]),
        child: SystemNotificationBanner(
          notification: notification,
          onTap: () => _handleTap(context, notification),
          onOpenLink: switch (notification.announcementUrl) {
            null => null,
            final url => () => _openLink(context, notification, url),
          },
        ),
      ),
    };

    final l10n = AppLocalizations.of(context);
    return ListView(
      // #267: add the bottom system-bar inset so the last item isn't
      // hidden behind the gesture / 3-button navigation bar.
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md + MediaQuery.of(context).viewPadding.bottom,
      ),
      children: [
        if (backupActive) ...[
          const _BackupReminderBanner(),
          const SizedBox(height: AppSpacing.sm),
        ],
        // Under the backup reminder when both show (specs/007 §5): the
        // secret words come first. Fixed like it — no swipe, no menu action
        // removes it; installing the release does.
        if (update != null) ...[
          _UpdateBanner(
            update: update,
            onTap: () => _openUpdate(context, update),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        // Security updates come before the trades that need action: the
        // user reads them before continuing one (specs/006 §3.4).
        for (final entry in sections.critical) ...[
          entryCard(entry),
          const SizedBox(height: AppSpacing.sm),
        ],
        if (pinned) _SectionHeader(l10n.tradesGroupNeedsAction),
        for (final entry in sections.needsAction) ...[
          entryCard(entry),
          const SizedBox(height: AppSpacing.sm),
        ],
        if (pinned && sections.recent.isNotEmpty)
          _SectionHeader(l10n.notifSectionRecent),
        for (final entry in sections.recent) ...[
          entryCard(entry),
          const SizedBox(height: AppSpacing.sm),
        ],
      ],
    );
  }

  /// The update banner was tapped: offer where to get the release from,
  /// the store that installed the app first when there is one.
  Future<void> _openUpdate(BuildContext context, AvailableUpdate update) async {
    final installer = await ref.read(installerPackageProvider.future);
    if (!context.mounted) return;
    await showUpdateDialog(
      context: context,
      update: update,
      installer: installer,
    );
  }

  /// A card swiped away (issue #610): hidden now, with an Undo; deleted once
  /// the snack bar closes any other way — timeout, another swipe, leaving
  /// the screen. The notifier outlives the screen, so the delete still runs.
  void _dismiss(List<NotificationModel> events) {
    final ids = {for (final n in events) n.id};
    // What was swiped, for an announcement: a correction that lands while
    // the snack bar is open is not it, and must not be dismissed in its place.
    final revisions = {
      for (final n in events)
        if (n.announcementRevision case final revision?) n.id: revision,
    };
    setState(() => _hidden.addAll(ids));
    final notifier = ref.read(notificationsProvider.notifier);
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    // A second swipe settles the first card's snack bar: it is deleted.
    messenger.hideCurrentSnackBar();
    messenger
        .showSnackBar(
          SnackBar(
            content: Text(l10n.notificationDeletedSnack(ids.length)),
            // With an action a snack bar would stay until dismissed, and
            // the notices would stay hidden without being deleted.
            persist: false,
            action: SnackBarAction(
              label: l10n.notificationDeletedUndo,
              onPressed: () {},
            ),
          ),
        )
        .closed
        .then((reason) async {
          if (reason != SnackBarClosedReason.action) {
            await Future.wait([
              for (final id in ids)
                notifier.delete(id, announcementRevision: revisions[id]),
            ]);
          }
          // Ids can come back (a chat card is re-created by the next
          // message), so none stays hidden once settled.
          if (mounted) setState(() => _hidden.removeAll(ids));
        });
  }

  /// A way into a trade on another node (#811): switch to that node if the
  /// user says so, restore the account there as any switch does, then
  /// [open] what was tapped. Run from the screen, not the card: once the
  /// node is the active one the card is rebuilt without its amber line.
  Future<void> _openOnItsNode(
    String node,
    String nodeName,
    VoidCallback open,
  ) async {
    if (_switching) return;
    _switching = true;
    try {
      final switched = await showOtherNodeSwitchDialog(
        context,
        nodeName: nodeName,
        onSwitch: () => switchActiveNode(ref, node),
      );
      if (switched == null || !mounted) return;
      if (!switched) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).errorSwitchingNode),
          ),
        );
        return;
      }
      await afterNodeSwitch(context, ref, nodeName);
      if (!mounted) return;
      open();
    } finally {
      _switching = false;
    }
  }

  /// Footer action of a group card — open the trade (or dispute) detail.
  /// The user is going to see where the trade stands, so its notices are
  /// read (issue #610); a dispute group, keyed without an order, by its ids.
  void _goToTrade(BuildContext context, List<NotificationModel> group) {
    final n = group.first;
    final notifier = ref.read(notificationsProvider.notifier);
    if (n.orderId != null) {
      notifier.markOrderAsRead(n.orderId!);
    } else {
      for (final e in group) {
        if (!e.isRead) notifier.markAsRead(e.id);
      }
    }
    if (n.orderId != null) {
      context.push(AppRoute.tradeDetailPath(n.orderId!));
    } else if (n.disputeId != null) {
      context.push(AppRoute.disputeDetailsPath(n.disputeId!));
    }
  }

  void _handleTap(BuildContext context, NotificationModel n) {
    // Opening a notice reads it (issue #610). Not awaited: the write must
    // never hold up the navigation. The resolver's chat card is the
    // exception: it opens the trade, not the dispute chat that owns its read
    // state, so the user has not seen those messages yet.
    if (!n.isRead && !n.isSolverChatCard) {
      ref.read(notificationsProvider.notifier).markAsRead(n.id);
    }
    void noId() {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).unableToOpenNotification),
          duration: const Duration(seconds: 2),
        ),
      );
    }

    // An announcement opens nothing: the card is the whole message, and its
    // link has its own button (specs/006 §6.2).
    if (n.isAnnouncement) return;

    switch (n.type) {
      case NotificationType.ratingReceived:
        n.orderId != null
            ? context.push(AppRoute.rateUserPath(n.orderId!))
            : noId();
      // A peer chat card opens that chat; the solver's opens the trade,
      // like a trade status card (the default below).
      case NotificationType.message
          when n.orderId != null && !n.isSolverChatCard:
        context.push(AppRoute.chatRoomPath(n.orderId!));
      case NotificationType.paymentReceived:
      case NotificationType.payment:
        n.orderId != null
            ? context.push(
              sellerFundingPath(
                n.orderId!,
                cashu: ref.read(isCashuModeProvider),
              ),
            )
            : noId();
      case NotificationType.invoiceRequest:
      case NotificationType.orderUpdate:
      case NotificationType.orderTaken:
        n.orderId != null
            ? context.push(AppRoute.addInvoicePath(n.orderId!))
            : noId();
      case NotificationType.dispute:
        n.disputeId != null
            ? context.push(AppRoute.disputeDetailsPath(n.disputeId!))
            : noId();
      case NotificationType.bondClaim:
        n.orderId != null
            ? context.push(AppRoute.bondPayoutPath(n.orderId!))
            : noId();
      case NotificationType.bondSlashed:
        BondSlashedDialog.show(context, n);
      default:
        n.orderId != null
            ? context.push(AppRoute.tradeDetailPath(n.orderId!))
            : noId();
    }
  }

  /// The announcement's one link (specs/006 §6.2): opened externally, never
  /// in the app. Reads the card too — the user is acting on it.
  Future<void> _openLink(
    BuildContext context,
    NotificationModel n,
    String url,
  ) async {
    if (!n.isRead) ref.read(notificationsProvider.notifier).markAsRead(n.id);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    var launched = false;
    try {
      launched = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      // A platform without a browser throws instead of returning false.
      launched = false;
    }
    if (!launched) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.unableToOpenNotification),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }
}

enum _MenuAction { markAllRead, clearAll }

/// A card's corners (DS-CMP-8).
const _cardRadius = 18.0;

/// A tile inside a card (guide §4).
const _tileRadius = 12.0;

// ── Swipe to delete ───────────────────────────────────────────────────────────

/// A card the user can swipe away, either way, to delete it. Screen readers
/// get the same through a custom action, since a swipe is not one they make.
///
/// Its background has the radius of the card it sits behind (DS-CMP-8).
class _Swipeable extends StatelessWidget {
  const _Swipeable({
    required super.key,
    required this.onDismissed,
    required this.child,
  });

  final VoidCallback onDismissed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // The red of a destructive action, as the modals use it.
    final red = OrderBookPalette.of(context).sell;
    Widget background(Alignment alignment) => Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: red.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(_cardRadius),
      ),
      child: Icon(Icons.delete_outline_rounded, color: red),
    );
    return Semantics(
      customSemanticsActions: {
        CustomSemanticsAction(
              label: AppLocalizations.of(context).deleteNotificationLabel,
            ):
            onDismissed,
      },
      child: Dismissible(
        key: key!,
        onDismissed: (_) => onDismissed(),
        background: background(Alignment.centerLeft),
        secondaryBackground: background(Alignment.centerRight),
        child: child,
      ),
    );
  }
}

// ── Section header ────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    // The header My Trades gives its groups, the pinned one included.
    final pal = ActivityPalette.of(context);
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.sm,
        bottom: AppSpacing.sm,
        left: AppSpacing.xs,
      ),
      child: Text(
        label.toUpperCase(),
        style: Theme.of(context).textTheme.bodySmall!.copyWith(
          color: pal.groupHeader,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

// ── Fixed banners ─────────────────────────────────────────────────────────────

class _BackupReminderBanner extends StatelessWidget {
  const _BackupReminderBanner();

  @override
  Widget build(BuildContext context) {
    final pal = ActivityPalette.of(context);
    final l10n = AppLocalizations.of(context);

    return _FixedBanner(
      icon: Icons.warning_amber_rounded,
      border: pal.chipWaitBorder,
      tileColor: pal.chipWaitBg,
      iconColor: pal.chipWaitInk,
      title: l10n.youMustBackUpYourAccount,
      subtitle: l10n.tapToViewAndSaveSecretWords,
      onTap: () => context.push(AppRoute.keyManagement),
    );
  }
}

/// A newer release of the app is out (specs/007-update-notice §5). Painted
/// in the lime of an action the user can take, where the backup reminder is
/// the amber of a warning.
class _UpdateBanner extends StatelessWidget {
  const _UpdateBanner({required this.update, required this.onTap});

  final AvailableUpdate update;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final pal = ActivityPalette.of(context);
    final l10n = AppLocalizations.of(context);

    return _FixedBanner(
      key: const ValueKey('update-banner'),
      icon: Icons.system_update_alt_rounded,
      border: pal.chipActionBorder,
      tileColor: pal.chipActionBg,
      iconColor: pal.chipActionInk,
      title: l10n.updateBannerTitle(update.version),
      subtitle: l10n.updateBannerSubtitle,
      onTap: onTap,
    );
  }
}

/// The banner pinned above the list: an icon tile, two lines and a chevron.
/// It is not a notification — it cannot be swiped away or cleared, and goes
/// only when what it asks for is done.
class _FixedBanner extends StatelessWidget {
  const _FixedBanner({
    super.key,
    required this.icon,
    required this.border,
    required this.tileColor,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color border;
  final Color tileColor;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);

    final radius = BorderRadius.circular(_cardRadius);

    // One node for a screen reader: a button named by both lines. The
    // children are excluded, so the tap is declared here too.
    return Semantics(
      button: true,
      enabled: true,
      label: '$title. $subtitle',
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        color: book.surface,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm + 2,
            ),
            // The border only: a fill here would cover the ripple.
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: border),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: tileColor,
                    borderRadius: BorderRadius.circular(_tileRadius),
                  ),
                  child: Icon(icon, color: iconColor, size: 18),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: book.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontSize: 11,
                          color: book.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, size: 20, color: book.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.notifications_off_outlined,
            size: 48,
            color: book.textTertiary,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            AppLocalizations.of(context).noNotifications,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: book.textTertiary),
          ),
        ],
      ),
    );
  }
}
