import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:mostro/features/account/screens/account_screen.dart';
import 'package:mostro/features/cashu/screens/cashu_wallet_screen.dart';
import 'package:mostro/features/cashu/screens/lock_escrow_screen.dart';
import 'package:mostro/features/home/screens/home_screen.dart';
import 'package:mostro/features/migration/screens/migrate_screen.dart';
import 'package:mostro/features/migration/screens/move_account_screen.dart';
import 'package:mostro/features/notifications/screens/notifications_screen.dart';
import 'package:mostro/features/order/screens/add_lightning_invoice_screen.dart';
import 'package:mostro/features/order/screens/add_order_screen.dart';
import 'package:mostro/features/order/screens/bond_payout_invoice_screen.dart';
import 'package:mostro/features/order/screens/pay_bond_invoice_screen.dart';
import 'package:mostro/features/order/screens/pay_lightning_invoice_screen.dart';
import 'package:mostro/features/order/screens/my_order_screen.dart';
import 'package:mostro/features/order/screens/take_order_screen.dart';
import 'package:mostro/features/chat/screens/chat_room_screen.dart';
import 'package:mostro/features/chat/screens/chat_rooms_screen.dart';
import 'package:mostro/features/deep_links/models/node_link_rules.dart';
import 'package:mostro/features/deep_links/screens/node_link_screen.dart';
import 'package:mostro/features/deep_links/screens/order_link_screen.dart';
import 'package:mostro/features/disputes/screens/dispute_chat_screen.dart';
import 'package:mostro/features/rate/screens/rate_counterpart_screen.dart';
import 'package:mostro/features/about/screens/about_screen.dart';
import 'package:mostro/features/about/screens/node_technical_data_screen.dart';
import 'package:mostro/features/settings/screens/nwc_wallet_screen.dart';
import 'package:mostro/features/reputation/screens/import_reputation_screen.dart';
import 'package:mostro/features/reputation/screens/reputation_screen.dart';
import 'package:mostro/features/settings/screens/log_report_screen.dart';
import 'package:mostro/features/settings/screens/notification_settings_screen.dart';
import 'package:mostro/features/settings/screens/settings_screen.dart';
import 'package:mostro/features/settings/screens/relays_screen.dart';
import 'package:mostro/features/support/screens/support_screen.dart';
import 'package:mostro/features/trades/screens/trade_detail_screen.dart';
import 'package:mostro/features/trades/screens/trades_screen.dart';
import 'package:mostro/features/walkthrough/providers/first_run_provider.dart';
import 'package:mostro/features/walkthrough/screens/node_choice_screen.dart';
import 'package:mostro/features/walkthrough/screens/walkthrough_screen.dart';

// ── Route name constants ───────────────────────────────────────────────────────

abstract final class AppRoute {
  static const walkthrough = '/walkthrough';

  /// The walkthrough, carrying the `mostro=` value of a node link the first
  /// run interrupted, so it ends on that node when it is trusted.
  static String walkthroughPath({String? nodeLink}) =>
      nodeLink == null
          ? walkthrough
          : Uri(
            path: walkthrough,
            queryParameters: {nodeLinkParameter: nodeLink},
          ).toString();
  static const chooseNode = '/choose-node';

  /// Importing an existing account's 12 words (#958): where the old web
  /// address sends a user moving to `app.mostro.network`, and the
  /// walkthrough's "I already use Mostro". Part of the first run; once it is
  /// complete, the import is Account's ([keyManagementImport]).
  static const migrate = '/migrate';
  static const home = '/';
  static const orderBook = '/order_book';
  static const addOrder = '/add_order';
  static const myOrder = '/my_order/:orderId';
  static const takeSell = '/take_sell/:orderId';
  static const takeBuy = '/take_buy/:orderId';
  static const payInvoice = '/pay_invoice/:orderId';
  static const payBond = '/pay_bond/:orderId';
  static const bondPayout = '/bond_payout/:orderId';
  static const addInvoice = '/add_invoice/:orderId';
  static const tradeDetail = '/trade_detail/:orderId';
  static const chatList = '/chat_list';
  static const chatRoom = '/chat_room/:orderId';
  static const keyManagement = '/key_management';

  /// The guided move off the old web address (#958), offered only there.
  static const moveAccount = '/move_account';

  /// Account with its import dialog open (#958).
  static const keyManagementImport = '$keyManagement?$importParameter=1';
  static const importParameter = 'import';
  static const settings = '/settings';
  static const about = '/about';
  static const support = '/support';
  static const aboutTechnical = '/about/technical';
  static const notifications = '/notifications';
  static const relays = '/relays';
  static const walletSettings = '/wallet_settings';
  static const connectWallet = '/connect_wallet';
  static const rateUser = '/rate_user/:orderId';
  static const disputeDetails = '/dispute_details/:disputeId';
  static const notificationSettings = '/notification_settings';
  static const logs = '/logs';
  static const importReputation = '/import_reputation';
  static const reputation = '/reputation';
  static const disputeChat = '/dispute_chat/:disputeId';

  /// Embedded Cashu wallet. Only reachable from Settings when the active node
  /// runs Cashu — the route is always registered, and the screen shows a
  /// disconnected wallet anywhere else.
  static const cashuWallet = '/cashu_wallet';

  /// Seller-side escrow funding, the Cashu counterpart of `payInvoice`.
  static const lockEscrow = '/lock_escrow/:orderId';

  static String lockEscrowPath(String orderId) => '/lock_escrow/$orderId';

  /// Opens a `mostro:` order link handed over by the OS, carried in `link`.
  static const orderLink = '/order_link';

  static String orderLinkPath(String link) =>
      Uri(path: orderLink, queryParameters: {'link': link}).toString();

  /// A link to a Mostro node (#949): `/node?mostro=<npub | hex>`.
  static const nodeLink = '/node';

  static String nodeLinkPath(String node) =>
      Uri(
        path: nodeLink,
        queryParameters: {nodeLinkParameter: node},
      ).toString();

  /// Build a path with a single [id] substituted for the `:orderId` segment.
  static String tradeDetailPath(String orderId) => '/trade_detail/$orderId';
  static String myOrderPath(String orderId) => '/my_order/$orderId';
  static String takeSellPath(String orderId) => '/take_sell/$orderId';
  static String takeBuyPath(String orderId) => '/take_buy/$orderId';
  static String payInvoicePath(String orderId) => '/pay_invoice/$orderId';

  /// [leave] opens the screen's leave prompt on arrival: the trade screen's
  /// Cancel for a maker waiting on their own deposit (#943).
  static String payBondPath(String orderId, {bool leave = false}) =>
      leave ? '/pay_bond/$orderId?leave=1' : '/pay_bond/$orderId';
  static String bondPayoutPath(String orderId) => '/bond_payout/$orderId';
  static String addInvoicePath(String orderId) => '/add_invoice/$orderId';
  static String chatRoomPath(String orderId) => '/chat_room/$orderId';
  static String rateUserPath(String orderId) => '/rate_user/$orderId';
  static String disputeDetailsPath(String disputeId) =>
      '/dispute_details/$disputeId';
  static String disputeChatPath(String disputeId) => '/dispute_chat/$disputeId';
}

// ── Router ─────────────────────────────────────────────────────────────────────

/// Riverpod container used by the router's redirect callback.
///
/// The container is populated by [MostroApp] via [routerContainer] before the
/// first navigation decision is made.
ProviderContainer? routerContainer;

const _firstRunRoutes = {
  AppRoute.walkthrough,
  AppRoute.chooseNode,
  AppRoute.migrate,
};

/// Where the first run sends [location] (with its [query]), or `null` to
/// stay. Until the first run is complete every route but its own three
/// (`/walkthrough`, then `/choose-node`, or `/migrate` to import an account)
/// leads to `/walkthrough` — a node link with its `mostro=` value kept, so a
/// trusted node ends the first run instead of the node choice (#949).
/// Afterwards `/choose-node` leads home: node switches then go through
/// Settings, which warns about a trade left behind. And `/migrate` leads to
/// Account's import, which warns about what the identity being replaced
/// still holds (#958).
@visibleForTesting
String? firstRunRedirect({
  required bool done,
  required String location,
  Map<String, String> query = const {},
}) {
  if (!done) {
    if (_firstRunRoutes.contains(location)) return null;
    return AppRoute.walkthroughPath(
      nodeLink: location == AppRoute.nodeLink ? query[nodeLinkParameter] : null,
    );
  }
  return switch (location) {
    AppRoute.chooseNode => AppRoute.home,
    AppRoute.migrate => AppRoute.keyManagementImport,
    _ => null,
  };
}

/// A screen stacked on Book. Nested under `/`, its path is [location]
/// without the leading slash, so its URL does not change.
GoRoute _onHome(
  String location, {
  required GoRouterWidgetBuilder builder,
  List<RouteBase> routes = const [],
}) => GoRoute(path: location.substring(1), builder: builder, routes: routes);

/// Application router.
///
/// Redirect logic: [firstRunRedirect], once `firstRunComplete` is known.
/// Once the user picks a node or skips the choice the flag is persisted and
/// the first run's redirect no longer fires.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoute.home,
  redirect: (context, state) {
    final container = routerContainer;
    if (container == null) return null;

    final firstRunAsync = container.read(firstRunProvider);

    return firstRunAsync.when(
      data:
          (done) => firstRunRedirect(
            done: done,
            location: state.matchedLocation,
            query: state.uri.queryParameters,
          ),
      // While loading or on error: fail-safe, no redirect (go to home).
      loading: () => null,
      error: (_, __) => null,
    );
  },
  routes: [
    GoRoute(
      path: AppRoute.walkthrough,
      builder:
          (_, state) => WalkthroughScreen(
            nodeLink: state.uri.queryParameters[nodeLinkParameter],
          ),
    ),
    GoRoute(
      path: AppRoute.chooseNode,
      builder: (_, __) => const NodeChoiceScreen(),
    ),
    GoRoute(path: AppRoute.migrate, builder: (_, __) => const MigrateScreen()),
    // Book is the start destination and every other screen sits on it: a
    // `go` to any of them, or a link from outside the app, builds Book
    // underneath, so back always ends on Book before it leaves the app.
    GoRoute(
      path: AppRoute.home,
      builder: (_, __) => const HomeScreen(),
      routes: [
        _onHome(AppRoute.orderBook, builder: (_, __) => const TradesScreen()),
        _onHome(
          AppRoute.addOrder,
          builder: (context, state) {
            final type = state.uri.queryParameters['type'] ?? 'sell';
            return AddOrderScreen(orderType: type);
          },
        ),
        _onHome(
          AppRoute.myOrder,
          builder:
              (context, state) =>
                  MyOrderScreen(orderId: state.pathParameters['orderId']!),
        ),
        _onHome(
          AppRoute.takeSell,
          builder:
              (context, state) => TakeOrderScreen(
                orderId: state.pathParameters['orderId']!,
                isBuying: true, // taker is buying BTC (taking a sell order)
              ),
        ),
        _onHome(
          AppRoute.takeBuy,
          builder:
              (context, state) => TakeOrderScreen(
                orderId: state.pathParameters['orderId']!,
                isBuying: false, // taker is selling BTC (taking a buy order)
              ),
        ),
        _onHome(
          AppRoute.payInvoice,
          builder:
              (context, state) => PayLightningInvoiceScreen(
                orderId: state.pathParameters['orderId']!,
              ),
        ),
        _onHome(
          AppRoute.payBond,
          builder:
              (context, state) => PayBondInvoiceScreen(
                orderId: state.pathParameters['orderId']!,
                confirmLeave: state.uri.queryParameters['leave'] == '1',
              ),
        ),
        _onHome(
          AppRoute.bondPayout,
          builder:
              (context, state) => BondPayoutInvoiceScreen(
                orderId: state.pathParameters['orderId']!,
              ),
        ),
        _onHome(
          AppRoute.addInvoice,
          builder:
              (context, state) => AddLightningInvoiceScreen(
                orderId: state.pathParameters['orderId']!,
              ),
        ),
        _onHome(
          AppRoute.tradeDetail,
          builder:
              (context, state) =>
                  TradeDetailScreen(orderId: state.pathParameters['orderId']!),
        ),
        _onHome(AppRoute.chatList, builder: (_, __) => const ChatRoomsScreen()),
        _onHome(
          AppRoute.chatRoom,
          builder:
              (context, state) =>
                  ChatRoomScreen(orderId: state.pathParameters['orderId']!),
        ),
        _onHome(
          AppRoute.keyManagement,
          builder:
              (_, state) => AccountScreen(
                openImport:
                    state.uri.queryParameters[AppRoute.importParameter] == '1',
              ),
        ),
        _onHome(AppRoute.settings, builder: (_, __) => const SettingsScreen()),
        _onHome(
          AppRoute.moveAccount,
          builder: (_, __) => const MoveAccountScreen(),
        ),
        _onHome(
          AppRoute.importReputation,
          builder: (_, __) => const ImportReputationScreen(),
        ),
        _onHome(
          AppRoute.reputation,
          builder: (_, __) => const ReputationScreen(),
        ),
        _onHome(
          AppRoute.support,
          builder: (_, __) => const SupportScreen(),
        ),
        _onHome(
          AppRoute.about,
          builder: (_, __) => const AboutScreen(),
          routes: [
            GoRoute(
              path: 'technical',
              builder: (_, __) => const NodeTechnicalDataScreen(),
            ),
          ],
        ),
        _onHome(
          AppRoute.notifications,
          builder: (_, __) => const NotificationsScreen(),
        ),
        _onHome(AppRoute.relays, builder: (_, __) => const RelaysScreen()),
        // One screen with two states (handoff 10c), so both paths reach it:
        // the settings row picks by connection state and old deep links
        // still work.
        _onHome(
          AppRoute.walletSettings,
          builder: (_, __) => const NwcWalletScreen(),
        ),
        _onHome(
          AppRoute.connectWallet,
          builder: (_, __) => const NwcWalletScreen(),
        ),
        _onHome(
          AppRoute.rateUser,
          builder:
              (context, state) => RateCounterpartScreen(
                orderId: state.pathParameters['orderId']!,
              ),
        ),
        _onHome(
          AppRoute.disputeDetails,
          builder:
              (context, state) => DisputeChatScreen(
                disputeId: state.pathParameters['disputeId']!,
              ),
        ),
        _onHome(
          AppRoute.notificationSettings,
          builder: (_, __) => const NotificationSettingsScreen(),
        ),
        _onHome(AppRoute.logs, builder: (_, __) => const LogReportScreen()),
        _onHome(
          AppRoute.disputeChat,
          builder:
              (context, state) => DisputeChatScreen(
                disputeId: state.pathParameters['disputeId']!,
              ),
        ),
        _onHome(
          AppRoute.cashuWallet,
          builder: (_, __) => const CashuWalletScreen(),
        ),
        _onHome(
          AppRoute.lockEscrow,
          builder:
              (context, state) =>
                  LockEscrowScreen(orderId: state.pathParameters['orderId']!),
        ),
        _onHome(
          AppRoute.orderLink,
          builder:
              (context, state) => OrderLinkScreen(
                link: state.uri.queryParameters['link'] ?? '',
              ),
        ),
        _onHome(
          AppRoute.nodeLink,
          builder:
              (context, state) => NodeLinkScreen(
                node: state.uri.queryParameters[nodeLinkParameter] ?? '',
              ),
        ),
      ],
    ),
  ],
);
