import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_id.dart';
import 'package:mostro/core/automation/automation_ids.dart';
import 'package:mostro/core/create_order_palette.dart';
import 'package:mostro/features/account/providers/identity_problem_provider.dart';
import 'package:mostro/features/account/widgets/identity_problem_card.dart';
import 'package:mostro/features/device_clock/providers/device_clock_provider.dart';
import 'package:mostro/features/device_clock/widgets/device_clock_card.dart';
import 'package:mostro/features/drawer/screens/drawer_menu.dart';
import 'package:mostro/features/home/providers/home_order_providers.dart';
import 'package:mostro/features/home/providers/order_reason_provider.dart';
import 'package:mostro/features/home/widgets/order_book_list.dart';
import 'package:mostro/features/home/widgets/order_filter_chip.dart';
import 'package:mostro/features/home/widgets/order_list_empty.dart';
import 'package:mostro/features/home/widgets/order_sort_sheet.dart';
import 'package:mostro/features/home/widgets/side_swipe.dart';
import 'package:mostro/features/install/widgets/pwa_install_card.dart';
import 'package:mostro/features/migration/models/web_origin.dart';
import 'package:mostro/features/migration/widgets/move_banner.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/add_order_button.dart';
import 'package:mostro/shared/widgets/book_notice_card.dart';
import 'package:mostro/shared/widgets/bottom_nav_bar.dart';
import 'package:mostro/shared/widgets/order_filter.dart';
import 'package:mostro/shared/widgets/pill_segmented.dart';
import 'package:mostro/shared/widgets/tab_app_bar.dart';
import 'package:mostro/features/home/widgets/order_list_skeleton.dart';

/// Side margin of every row on the screen (handoff 4b).
const double _sideInset = 18;

/// Buy/Sell switch: the list cross-fades, with no slide.
const Duration _switchDuration = Duration(milliseconds: 150);

/// Where tapping [order] leads: its own screen for an order of ours, the take
/// flow for its side otherwise.
///
/// Decided by the order, never by the tab on screen: during the tab
/// cross-fade the outgoing list is still tappable while the tab already names
/// the other side.
@visibleForTesting
String routeForOrder(OrderItem order) {
  if (order.isMine) return AppRoute.myOrderPath(order.id);
  return order.kind == 'sell'
      ? AppRoute.takeSellPath(order.id)
      : AppRoute.takeBuyPath(order.id);
}

/// Home screen — the public order book (order-book handoff, variant 4b).
///
/// App bar, Buy/Sell segmented tabs, filter row with the order count and the
/// sort, the order cards, and the create-order button (variant 4d).
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool _drawerOpen = false;

  void _toggleDrawer() => setState(() => _drawerOpen = !_drawerOpen);

  void _openOrder(String id) {
    final allOrders = ref.read(orderBookProvider).valueOrNull ?? [];
    final order = allOrders.where((o) => o.id == id).firstOrNull;
    // Taken or cancelled between the frame that showed it and the tap.
    if (order == null) return;
    context.push(routeForOrder(order));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pal = OrderBookPalette.of(context);
    final filteredOrders = ref.watch(filteredOrdersProvider);
    // Highlight chips computed once per visible list (not per card).
    final orderReasons = ref.watch(orderReasonsProvider);
    final orderType = ref.watch(homeOrderTypeProvider);
    final sort = ref.watch(orderSortProvider);
    final activeFilters = ref.watch(
      orderFiltersProvider.select((f) => f.activeCount),
    );
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isDesktop = screenWidth >= AppBreakpoints.desktop;
    void selectSide(OrderType type) =>
        ref.read(homeOrderTypeProvider.notifier).state = type;

    // ── Order list: responsive column count ──────────────────────────────────
    final columns =
        isDesktop
            ? 3
            : screenWidth >= AppBreakpoints.tablet
            ? 2
            : 1;

    // Shimmer while loading, error state, empty state, or the live list.
    final book = ref.watch(orderBookProvider);
    final orders = book.when(
      loading: () => const OrderListSkeleton(),
      error:
          (_, __) => _OrderBookError(
            palette: pal,
            onRetry: () => ref.invalidate(orderBookProvider),
          ),
      data:
          (_) =>
              filteredOrders.isEmpty
                  ? const OrderListEmpty()
                  : OrderBookList(
                    orders: filteredOrders,
                    reasons: orderReasons,
                    columns: columns,
                    onOrderTap: _openOrder,
                  ),
    );

    // One card at a time in the fixed header: no identity to trade with
    // comes first, then a clock nobody can trade with, then an offer. The
    // first two do not wait for the book to load.
    final identityProblem = ref.watch(identityProblemProvider) != null;
    final clockNotice = ref.watch(
      deviceClockProvider.select((clock) => clock.notice != null),
    );

    // ── Main content column ───────────────────────────────────────────────────
    // The book's height bounds the move banner: it shares this fixed header
    // with the app bar, the tabs and the filter row (#958).
    final mainContent = LayoutBuilder(
      builder: (context, constraints) {
        final bookHeight =
            identityProblem || clockNotice
                ? BookNoticeCard.bookHeightFor(context, constraints.maxHeight)
                : constraints.maxHeight;
        final column = Column(
          children: [
            TabAppBar(
              onMenuTap: isDesktop ? null : _toggleDrawer,
              // Mostro shuffles while the book keeps the user waiting.
              waiting: book.isLoading,
            ),
            // Offered once the book has loaded: never before the user has
            // seen the app work (#778). Nothing at all off web and in the
            // installed app. On the old web address the move comes first,
            // and installing the app from there would only tie it to the
            // address being left (#958).
            if (identityProblem)
              IdentityProblemCard(bookHeight: bookHeight)
            else if (clockNotice)
              DeviceClockCard(bookHeight: bookHeight)
            else if (book.hasValue)
              ref.watch(onOldWebOriginProvider)
                  ? MoveBanner(bookHeight: constraints.maxHeight)
                  : const PwaInstallCard(),
            _SideTabs(
              palette: pal,
              selected: orderType,
              onSelected: selectSide,
            ),
            _FilterRow(
              palette: pal,
              count: filteredOrders.length,
              sort: sort,
              activeFilters: activeFilters,
              // Loading or failed: there is no book yet to count or to sort.
              showsOrders: book.hasValue,
            ),
            Expanded(
              // A horizontal swipe over the book flips Buy / Sell like the tabs.
              child: SideSwipe(
                current: orderType,
                onChanged: selectSide,
                child: AnimatedSwitcher(
                  duration: _switchDuration,
                  layoutBuilder:
                      (current, previous) => Stack(
                        fit: StackFit.expand,
                        children: [...previous, if (current != null) current],
                      ),
                  // Keyed by side only: a book update within the same tab rebuilds
                  // the list in place instead of fading it.
                  child: KeyedSubtree(key: ValueKey(orderType), child: orders),
                ),
              ),
            ),
          ],
        );
        if (bookHeight <= constraints.maxHeight) return column;
        return SingleChildScrollView(
          // The list below keeps the primary controller.
          primary: false,
          child: SizedBox(height: bookHeight, child: column),
        );
      },
    );

    // ── Scaffold layout ───────────────────────────────────────────────────────
    // Desktop: persistent sidebar + main content in a Row (no overlay drawer).
    // Mobile/tablet: Stack with optional overlay drawer.
    final body =
        isDesktop
            ? Row(
              children: [
                const DrawerMenu(persistent: true),
                const VerticalDivider(width: 1),
                Expanded(child: mainContent),
              ],
            )
            : Stack(
              children: [
                mainContent,
                if (_drawerOpen)
                  DrawerMenu(
                    onClose: () => setState(() => _drawerOpen = false),
                  ),
              ],
            );

    // The scaffold background is overridden at the theme level so shared
    // chrome that reads scaffoldBackgroundColor matches the page with no seam.
    return Theme(
      data: theme.copyWith(scaffoldBackgroundColor: pal.bg),
      child: Scaffold(
        backgroundColor: pal.bg,
        body: body,
        floatingActionButton: const AddOrderButton(),
        bottomNavigationBar: const BottomNavBar(),
      ),
    );
  }
}

// ── Buy / Sell ────────────────────────────────────────────────────────────────

/// Pill-shaped segmented control. The Buy BTC tab lists sell orders (the
/// taker buys) and vice versa, so the automation ids follow the visible
/// label, not the side they filter.
class _SideTabs extends StatelessWidget {
  const _SideTabs({
    required this.palette,
    required this.selected,
    required this.onSelected,
  });

  final OrderBookPalette palette;
  final OrderType selected;
  final ValueChanged<OrderType> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final create = CreateOrderPalette.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _sideInset),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: palette.tabTrack,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Row(
            children: [
              Expanded(
                child: _SideTab(
                  label: l10n.tabBuyBtc,
                  isSelected: selected == OrderType.buy,
                  palette: palette,
                  activeStyle: PillActiveStyle(
                    fill: palette.tabActiveFill,
                    border: palette.tabActiveBorder,
                    ink: palette.limeInk,
                  ),
                  onTap: () => onSelected(OrderType.buy),
                ).withAutomationId(AutomationIds.orderBookTabBuy),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: _SideTab(
                  label: l10n.tabSellBtc,
                  isSelected: selected == OrderType.sell,
                  palette: palette,
                  // Coral, like the Sell tab of create order (5a/5b).
                  activeStyle: PillActiveStyle(
                    fill: create.sellActiveBg,
                    border: create.sellActiveBorder,
                    ink: create.sellInk,
                  ),
                  onTap: () => onSelected(OrderType.sell),
                ).withAutomationId(AutomationIds.orderBookTabSell),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SideTab extends StatelessWidget {
  const _SideTab({
    required this.label,
    required this.isSelected,
    required this.palette,
    required this.activeStyle,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final OrderBookPalette palette;
  final PillActiveStyle activeStyle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(999));

    return Semantics(
      selected: isSelected,
      inMutuallyExclusiveGroup: true,
      // The fill sits under the Material and the InkWell on it, so the ripple
      // paints over the active tab's tint instead of beneath it.
      child: AnimatedContainer(
        duration: _switchDuration,
        // Both halves carry the 1px border (transparent when inactive) so
        // switching does not shift their height.
        decoration: BoxDecoration(
          color: isSelected ? activeStyle.fill : Colors.transparent,
          borderRadius: radius,
          border: Border.all(
            color: isSelected ? activeStyle.border : Colors.transparent,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected ? activeStyle.ink : palette.textSecondary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Filter row ────────────────────────────────────────────────────────────────

/// "Filter" chip + order count · current sort, which opens the sort picker.
class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.palette,
    required this.count,
    required this.sort,
    required this.activeFilters,
    required this.showsOrders,
  });

  final OrderBookPalette palette;
  final int count;
  final OrderSort sort;

  /// Filters narrowing the book, for the chip's badge (0 = none).
  final int activeFilters;

  /// Whether the book has loaded. Until it has, only the filter chip shows:
  /// "0 orders" and a sort picker over nothing would both be misleading.
  final bool showsOrders;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(_sideInset, 14, _sideInset, 12),
      child: Row(
        children: [
          Flexible(
            child: OrderFilterChip(
              palette: palette,
              activeCount: activeFilters,
              onTap: () => showOrderFilterDialog(context),
            ),
          ),
          if (showsOrders) ...[
            const SizedBox(width: 8),
            // The whole word, never "15 o…": on a very narrow screen it wraps.
            Flexible(
              child: Text(
                l10n.ordersCount(count),
                style: TextStyle(fontSize: 12, color: palette.textTertiary),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () => showOrderSortSheet(context),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            orderSortLabel(l10n, sort),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: palette.sortLabel,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 16,
                          color: palette.sortLabel,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── Error state ───────────────────────────────────────────────────────────────

class _OrderBookError extends StatelessWidget {
  const _OrderBookError({required this.palette, required this.onRetry});

  final OrderBookPalette palette;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.errorLoadingOrders,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: palette.textSecondary),
            ),
            const SizedBox(height: AppSpacing.md),
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(foregroundColor: palette.limeText),
              child: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
