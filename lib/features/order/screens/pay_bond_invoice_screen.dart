import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_id.dart';
import 'package:mostro/core/automation/automation_ids.dart';
import 'package:mostro/core/daemon_errors.dart';
import 'package:mostro/core/invoice_palette.dart';
import 'package:mostro/features/about/providers/mostro_node_provider.dart';
import 'package:mostro/features/order/models/bond_rules.dart';
import 'package:mostro/features/order/models/invoice_rules.dart';
import 'package:mostro/features/order/providers/bond_providers.dart';
import 'package:mostro/features/order/providers/exchange_rate_provider.dart';
import 'package:mostro/features/order/providers/invoice_providers.dart';
import 'package:mostro/features/order/providers/trade_state_provider.dart';
import 'package:mostro/features/order/widgets/bond_widgets.dart';
import 'package:mostro/features/order/widgets/invoice_clock.dart';
import 'package:mostro/features/order/widgets/invoice_widgets.dart';
import 'package:mostro/features/order/widgets/order_detail_cards.dart';
import 'package:mostro/features/order/widgets/order_node_qr.dart';
import 'package:mostro/features/settings/providers/nwc_provider.dart';
import 'package:mostro/features/trades/providers/trades_providers.dart'
    show refreshTrades, tradeInfoProvider;
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/mascot/mascot_cues.dart';
import 'package:mostro/shared/utils/platform_int64.dart';
import 'package:mostro/shared/widgets/mostro_modal.dart';
import 'package:mostro/shared/widgets/nwc_payment_widget.dart';
import 'package:mostro/features/cashu/seller_funding_route.dart';
import 'package:mostro/features/settings/providers/escrow_mode_provider.dart';
import 'package:mostro/src/rust/api/types.dart'
    show BondInfo, OrderStatus, TradeInfo, TradeRole, TradeUpdate;

/// User docs the explainer links to; the same page About opens.
const _docsUrl = 'https://mostro.network/docs-english/';

/// 14 · Anti-abuse deposit — Route `/pay_bond/:orderId`.
///
/// The taker pays the bond hold invoice the daemon asks for before the trade
/// starts (`docs/ANTI_ABUSE_BOND.md` §6.1). 14a puts the amount first, the
/// three things that can happen to it, and the wallet as the primary action
/// (Copy on web, see [copyLeadsInvoice]); 14b is the same scroll with the
/// long explanation open, the QR still under the amount. Mostro detects the
/// payment and the trade moves on: the screen leaves on its own.
class PayBondInvoiceScreen extends ConsumerStatefulWidget {
  const PayBondInvoiceScreen({
    super.key,
    required this.orderId,
    this.confirmLeave = false,
  });

  final String orderId;

  /// Opened by the trade screen's Cancel for a maker waiting on their own
  /// deposit: ask at once whether to drop the order, and go back on No
  /// (#943). The cancel itself stays this screen's (docs/ANTI_ABUSE_BOND.md
  /// §6.2). A taker's Cancel never comes here, so it is ignored for one.
  final bool confirmLeave;

  @override
  ConsumerState<PayBondInvoiceScreen> createState() =>
      _PayBondInvoiceScreenState();
}

class _PayBondInvoiceScreenState extends ConsumerState<PayBondInvoiceScreen>
    with InvoiceClock {
  static const _copiedFeedback = Duration(milliseconds: 1200);

  bool _waiting = false;
  bool _canceling = false;
  bool _requesting = false;
  bool _manualMode = false;
  bool _navigated = false;
  bool _sweptExpired = false;
  bool _noWalletApp = false;
  bool _leavePrompted = false;
  Timer? _copiedTimer;

  @override
  void dispose() {
    _copiedTimer?.cancel();
    super.dispose();
  }

  void _onPaymentDetected() {
    if (!mounted) return;
    setState(() => _waiting = true);
  }

  /// Leaving cancels something that exists, the take or the unpublished
  /// order, so it asks first (DS-CMP-20).
  ///
  /// [backOnNo]: opened to leave ([PayBondInvoiceScreen.confirmLeave]), a No
  /// returns to the screen the user came from instead of the payment.
  Future<void> _confirmLeave({
    required bool maker,
    bool backOnNo = false,
  }) async {
    if (_canceling) return;
    final l10n = AppLocalizations.of(context);
    final confirmed = await showMostroDialog<bool>(
      context: context,
      builder:
          (ctx) => MostroDialog(
            title: maker ? l10n.bondLeaveMakerTitle : l10n.bondLeaveTakerTitle,
            body: maker ? l10n.bondLeaveMakerBody : l10n.bondLeaveTakerBody,
            secondary: ModalAction(
              label: l10n.noButtonLabel,
              onPressed: () => Navigator.pop(ctx, false),
            ),
            primary: ModalAction(
              label: l10n.yesCancelButtonLabel,
              onPressed: () => Navigator.pop(ctx, true),
              tone: ModalTone.destructive,
              automationId: AutomationIds.bondCancelConfirm,
            ),
          ),
    );
    if (!mounted || _navigated) return;
    if (confirmed != true) {
      if (backOnNo) await Navigator.of(context).maybePop();
      return;
    }
    await _cancel(maker: maker);
  }

  /// Walk away, once confirmed. Both sides send the daemon a cancel. A taker's releases the bond and the order
  /// stays in the book. A maker's waits for the answer (mostro#996): the
  /// daemon closes the unpublished order and cancels the bond invoice, or —
  /// on an older daemon that refuses it — the core drops the row locally. A
  /// bond that locked first leaves the order published: the error says so
  /// (docs/ANTI_ABUSE_BOND.md §6.2).
  Future<void> _cancel({required bool maker}) async {
    if (_canceling) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _canceling = true);
    try {
      await ref.read(cancelBondWindowProvider)(widget.orderId);
      // The core's `canceled` update may already have left the screen.
      if (!mounted || _navigated) return;
      _navigated = true;
      refreshTrades(ref);
      if (maker) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.bondAbandoned)));
      }
      context.go(AppRoute.home);
    } catch (e) {
      // A lock that beat the cancel was already told by the listener.
      if (!mounted || _navigated) return;
      ref.read(mascotCueProvider.notifier).daemonRefused(e);
      if (maker && e.toString().contains('MakerCancelRefused')) {
        await _offerRemoval();
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            localizedDaemonError(l10n, e, fallback: l10n.cancelRequestFailed),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _canceling = false);
    }
  }

  /// The node refused the maker's cancel and showed no sign of a lock: an
  /// older node, or a deposit whose confirmation is late. Only the user knows
  /// whether they paid, so dropping the order is theirs to choose, and only
  /// from this device (docs/ANTI_ABUSE_BOND.md §6.2).
  Future<void> _offerRemoval() async {
    final l10n = AppLocalizations.of(context);
    final remove = await showMostroDialog<bool>(
      context: context,
      builder:
          (ctx) => MostroDialog(
            title: l10n.bondCancelRefusedTitle,
            body: l10n.bondCancelRefusedBody,
            secondary: ModalAction(
              label: l10n.bondKeepWaiting,
              onPressed: () => Navigator.pop(ctx, false),
            ),
            primary: ModalAction(
              label: l10n.bondRemoveFromDevice,
              onPressed: () => Navigator.pop(ctx, true),
              tone: ModalTone.destructive,
              automationId: AutomationIds.bondRemoveFromDevice,
            ),
          ),
    );
    if (!mounted || _navigated || remove != true) return;
    try {
      await ref.read(abandonBondedOrderProvider)(widget.orderId);
      if (!mounted || _navigated) return;
      _navigated = true;
      refreshTrades(ref);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.bondAbandoned)));
      context.go(AppRoute.home);
    } catch (e) {
      if (!mounted || _navigated) return;
      ref.read(mascotCueProvider.notifier).daemonRefused(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            localizedDaemonError(l10n, e, fallback: l10n.cancelRequestFailed),
          ),
        ),
      );
    }
  }

  /// A row restored without its bolt11 (fresh device): the same-take
  /// re-request, which the daemon answers with the same invoice.
  Future<void> _requestAgain() async {
    if (_requesting) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _requesting = true);
    try {
      await ref.read(requestBondInvoiceAgainProvider)(widget.orderId);
      if (!mounted) return;
      refreshTrades(ref);
    } catch (e) {
      if (!mounted) return;
      ref.read(mascotCueProvider.notifier).daemonRefused(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            localizedDaemonError(l10n, e, fallback: l10n.bondRequestFailed),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _requesting = false);
    }
  }

  Future<void> _openWallet(String invoice) async {
    var launched = false;
    try {
      launched = await launchUrl(
        Uri.parse('lightning:$invoice'),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      launched = false;
    }
    if (!launched && mounted) setState(() => _noWalletApp = true);
  }

  Future<void> _copy(String invoice) async {
    await Clipboard.setData(ClipboardData(text: invoice));
    if (!mounted) return;
    _copiedTimer?.cancel();
    setState(() {
      _copiedTimer = Timer(_copiedFeedback, () {
        if (mounted) setState(() => _copiedTimer = null);
      });
    });
  }

  Future<void> _share(String invoice) async {
    try {
      await SharePlus.instance.share(ShareParams(text: invoice));
    } catch (e, st) {
      debugPrint('[PayBondInvoiceScreen] share failed: $e\n$st');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).shareFailed)),
      );
    }
  }

  Future<void> _openDocs() async {
    try {
      await launchUrl(
        Uri.parse(_docsUrl),
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      debugPrint('[PayBondInvoiceScreen] docs link failed: $e');
    }
  }

  /// What a `canceled` / `expired` during the bond window means, by the cause
  /// the core attached — never "taken by another user" when it cannot know.
  String? _cancelMessage(
    AppLocalizations l10n,
    TradeUpdate update, {
    required bool maker,
  }) {
    if (update.status == OrderStatus.expired) {
      return maker ? l10n.bondExpiredNoticeMaker : l10n.bondExpiredNotice;
    }
    return switch (bondCancelCopy(update.reason)) {
      BondCancelCopy.lostRace => l10n.bondLostRace,
      BondCancelCopy.makerCanceled => l10n.bondMakerCanceled,
      BondCancelCopy.own => maker ? l10n.bondAbandoned : null,
      BondCancelCopy.expired =>
        maker ? l10n.bondExpiredNoticeMaker : l10n.bondExpiredNotice,
      BondCancelCopy.neutral => l10n.orderNoLongerActive,
    };
  }

  void _listen(AppLocalizations l10n, TradeRole? role, {required bool maker}) {
    ref.listen<AsyncValue<TradeUpdate>>(tradeUpdatesProvider, (prev, next) {
      final update = next.valueOrNull;
      if (update == null || _navigated || !mounted) return;
      if (update.orderId != widget.orderId) return;
      switch (update.status) {
        case OrderStatus.waitingTakerBond:
        case OrderStatus.waitingMakerBond:
        case OrderStatus.inProgress:
          break;
        // A maker's bond locked: the daemon published the order, which now
        // waits for a taker on My Order (docs/ANTI_ABUSE_BOND.md §6.2). For
        // a taker `pending` is the book's word for the order and says
        // nothing about the bond.
        case OrderStatus.pending:
          if (!maker) break;
          _navigated = true;
          refreshTrades(ref);
          // The bond locked while the maker was cancelling: the cancel
          // lost, and the order it meant to drop is now live.
          if (_canceling) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(l10n.bondAlreadyLocked)));
          }
          context.go(AppRoute.myOrderPath(widget.orderId));
        case OrderStatus.canceled:
        case OrderStatus.cooperativelyCanceled:
        case OrderStatus.canceledByAdmin:
        case OrderStatus.expired:
          _navigated = true;
          refreshTrades(ref);
          final message = _cancelMessage(l10n, update, maker: maker);
          if (message != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(message)));
          }
          context.go(AppRoute.home);
        // The bond locked and the trade flow started: hand over to the
        // step the daemon opened. A seller-as-taker locks the trade amount
        // next (two HTLCs, each approved by the user); a buyer adds their
        // invoice; anything further along is the trade screen.
        case OrderStatus.waitingPayment:
          _navigated = true;
          refreshTrades(ref);
          context.go(AppRoute.tradeDetailPath(widget.orderId));
          if (role == TradeRole.seller) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(l10n.bondLockedNowEscrow)));
            context.push(
              sellerFundingPath(
                widget.orderId,
                cashu: ref.read(isCashuModeProvider),
              ),
            );
          }
        case OrderStatus.waitingBuyerInvoice:
          _navigated = true;
          refreshTrades(ref);
          context.go(AppRoute.tradeDetailPath(widget.orderId));
          if (role == TradeRole.buyer) {
            context.push(AppRoute.addInvoicePath(widget.orderId));
          }
        default:
          _navigated = true;
          refreshTrades(ref);
          context.go(AppRoute.tradeDetailPath(widget.orderId));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final l10n = AppLocalizations.of(context);
    final tradeAsync = ref.watch(tradeInfoProvider(widget.orderId));
    final trade = tradeAsync.valueOrNull;
    final bond = trade?.bond;
    final maker = bondIsMakers(bond, isMine: trade?.order.isMine ?? false);
    trackInvoiceDeadline(_countdownEnd(trade, maker: maker));
    _listen(l10n, trade?.role, maker: maker);
    if (widget.confirmLeave && maker && !_leavePrompted) {
      _leavePrompted = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _confirmLeave(maker: true, backOnNo: true);
      });
    }

    final canPop = Navigator.of(context).canPop();
    final appBar = InvoiceAppBar(
      title: l10n.bondTitle,
      onBack: canPop ? () => Navigator.of(context).maybePop() : null,
    );

    if (tradeAsync.isLoading && trade == null) {
      return Scaffold(
        backgroundColor: book.bg,
        appBar: appBar,
        body: _withId(const Center(child: CircularProgressIndicator())),
      );
    }
    if (trade == null) {
      return Scaffold(
        backgroundColor: book.bg,
        appBar: appBar,
        body: _withId(Center(child: Text(l10n.tradeLoadError))),
      );
    }

    // A row restored on a fresh device carries no bond at all, not just no
    // bolt11 (docs/ANTI_ABUSE_BOND.md §6.5): the same missing-invoice state.
    final invoice = bond?.invoice ?? '';
    if (bond == null || invoice.isEmpty) {
      return _missingInvoice(l10n, appBar, maker: maker);
    }
    final amountSats = bond.amountSats.toInt();

    return Scaffold(
      backgroundColor: book.bg,
      appBar: appBar,
      body: ValueListenableBuilder<Duration?>(
        valueListenable: invoiceRemaining,
        // Built outside the countdown's builder, so a tick does not
        // re-encode it: a QR is costly to encode.
        child: _identifiedQr(l10n, invoice, node: trade.order.nodePubkey),
        builder:
            (context, remaining, qr) =>
                remaining == Duration.zero && !_waiting
                    ? _withId(_expired(l10n, maker: maker))
                    : _payable(
                      l10n,
                      trade: trade,
                      bond: bond,
                      invoice: invoice,
                      qr: qr!,
                      amountSats: amountSats,
                      remaining: remaining,
                      maker: maker,
                    ),
      ),
    );
  }

  /// When the bond's countdown ends (unix seconds), or null when unknown.
  int? _countdownEnd(TradeInfo? trade, {required bool maker}) {
    final bond = trade?.bond;
    final orderExpiresAt = trade?.order.expiresAt;
    return bondCountdownEnd(
      invoiceExpiresAt:
          bond?.expiresAt == null ? null : platformInt64ToInt(bond!.expiresAt!),
      orderExpiresAt:
          orderExpiresAt == null ? null : platformInt64ToInt(orderExpiresAt),
      maker: maker,
    );
  }

  Widget _payable(
    AppLocalizations l10n, {
    required TradeInfo trade,
    required BondInfo bond,
    required String invoice,
    required Widget qr,
    required int amountSats,
    required Duration? remaining,
    required bool maker,
  }) {
    final open = ref.watch(bondExplainerOpenProvider);
    // The countdown's whole run, from the bond request to its end: it sets
    // when the pill and the band turn urgent (DS-CMP-21).
    final end = _countdownEnd(trade, maker: maker);
    final window =
        end == null
            ? null
            : Duration(seconds: end - platformInt64ToInt(bond.requestedAt));
    final node = ref.watch(mostroNodeProvider).valueOrNull;
    final rate =
        ref.watch(exchangeRateProvider(trade.order.fiatCode)).valueOrNull;
    final fiat = bondFiatEquivalent(
      sats: amountSats,
      rate: rate,
      fiatCode: trade.order.fiatCode,
    );
    final fiatLine =
        fiat == null
            ? l10n.bondComesBack
            : l10n.bondFiatComesBack(
              formatBondFiat(l10n.localeName, fiat, trade.order.fiatCode),
            );
    // The timeout consequence is the node's policy; the dispute one always
    // applies (docs/ANTI_ABUSE_BOND.md §8.2). Unknown policy warns.
    final slashOnTimeout = bondWarnsTimeout(node?.bondSlashOnWaitingTimeout);
    // A connected wallet pays the bolt11 itself; the disclosures around it
    // (refundable, consequences, countdown, cancel) stay where they are.
    final nwc = ref.watch(isWalletConnectedProvider) && !_manualMode;

    return LayoutBuilder(
      builder:
          (context, constraints) => SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              kInvoiceGutter,
              4,
              kInvoiceGutter,
              kInvoiceGutter + MediaQuery.of(context).viewPadding.bottom,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - 4 - kInvoiceGutter,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (open) ...[
                      BondAmountRow(
                        label: l10n.bondRefundableLabel,
                        sats: amountSats,
                        remaining: remaining,
                        window: window,
                        timeLabel: l10n.bondPayWithinLabel,
                        hours: l10n.invoiceCountdownHours,
                        unit: l10n.satsUnitLabel,
                        // Opening the explainer keeps the QR in the amount's
                        // card (DS-CMP-23): it opens by default, so hiding it
                        // left a first-time payer with only the wallet link.
                        child: qr,
                      ),
                    ] else ...[
                      InvoiceHeroCard(
                        label: l10n.bondRefundableLabel,
                        sats: amountSats,
                        semanticsLabel: l10n.bondPaySemantics(
                          amountSats.toString(),
                        ),
                        contextLine: fiatLine,
                        child: qr,
                      ),
                      if (remaining != null) ...[
                        const SizedBox(height: 12),
                        InvoiceTimeBand(
                          remaining: remaining,
                          window: window,
                          sentence:
                              maker
                                  ? l10n.bondPublishesIn
                                  : l10n.bondReleasesIn,
                          hours: l10n.invoiceCountdownHours,
                        ),
                      ],
                      const SizedBox(height: 12),
                      BondConsequenceCard(
                        rows: _consequences(l10n, slashOnTimeout),
                      ),
                    ],
                    const SizedBox(height: 12),
                    BondExplainerToggle(
                      label: l10n.bondWhyTitle,
                      open: open,
                      onPressed:
                          () =>
                              ref
                                  .read(bondExplainerOpenProvider.notifier)
                                  .toggle(),
                    ).withAutomationId(AutomationIds.bondExplainer),
                    if (open) ...[
                      const SizedBox(height: 12),
                      BondExplainerBody(
                        paragraphs: _explainer(l10n, slashOnTimeout),
                        linkLabel: l10n.bondReadDocs,
                        onLink: _openDocs,
                      ),
                    ],
                    // The trade's context rows join the ID row (DS-CMP-22)
                    // once the explainer is open.
                    const SizedBox(height: 12),
                    OrderDataCard(
                      rows: [
                        if (open)
                          ..._context(
                            l10n,
                            trade,
                            node?.bondAmountPct,
                            maker: maker,
                          ),
                        OrderIdRow(
                          orderId: widget.orderId,
                          automationId: AutomationIds.bondOrderId,
                        ),
                      ],
                    ),
                    const Spacer(),
                    const SizedBox(height: 16),
                    if (nwc)
                      ..._nwcFooter(
                        l10n,
                        invoice,
                        amountSats: amountSats,
                        maker: maker,
                      )
                    else
                      ..._footer(l10n, invoice, maker: maker),
                  ],
                ),
              ),
            ),
          ),
    );
  }

  List<BondConsequence> _consequences(
    AppLocalizations l10n,
    bool slashOnTimeout,
  ) {
    final book = OrderBookPalette.of(context);
    final palette = InvoicePalette.of(context);
    return [
      BondConsequence(
        icon: Icons.lock_outline,
        color: palette.icon,
        sentence: l10n.bondRowHeld,
        boldPart: l10n.bondRowHeldBold,
      ),
      BondConsequence(
        icon: Icons.lock_open_outlined,
        color: book.lime,
        sentence: l10n.bondRowReleased,
        boldPart: l10n.bondRowReleasedBold,
      ),
      BondConsequence(
        icon: Icons.warning_amber_outlined,
        color: palette.cancelDanger,
        sentence: slashOnTimeout ? l10n.bondRowLostTimeout : l10n.bondRowLost,
        boldPart: l10n.bondRowLostBold,
      ),
    ];
  }

  List<InlineSpan> _explainer(AppLocalizations l10n, bool slashOnTimeout) {
    return [
      TextSpan(text: l10n.bondWhyCustody),
      TextSpan(text: l10n.bondWhyHold),
      TextSpan(
        text: slashOnTimeout ? l10n.bondWhyDisputeTimeout : l10n.bondWhyDispute,
      ),
    ];
  }

  List<Widget> _context(
    AppLocalizations l10n,
    TradeInfo trade,
    double? bondAmountPct, {
    required bool maker,
  }) {
    final fiat = formatInvoiceFiat(l10n, trade);
    final buying = bondPayerIsBuying(trade.order.kind, maker: maker);
    final share = bondSharePercent(bondAmountPct);
    return [
      if (fiat != null)
        OrderDataRow(
          icon: Icons.receipt_long_outlined,
          label: l10n.bondContextOrder,
          value: OrderDataValue(
            buying ? l10n.bondContextBuy(fiat) : l10n.bondContextSell(fiat),
          ),
        ),
      if (share != null)
        OrderDataRow(
          icon: Icons.percent_rounded,
          label: l10n.bondContextEquals,
          value: OrderDataValue(l10n.bondContextPercent(share), figures: true),
        ),
    ];
  }

  /// The QR with the bolt11 readout beside it, the one node that carries
  /// `bond.invoice.text` in both states. A sibling, not a wrapper: a readout
  /// hides what it wraps from screen readers, and the QR keeps its own
  /// description. One pixel, not zero: a zero-size box has no semantics node.
  Widget _identifiedQr(
    AppLocalizations l10n,
    String invoice, {
    required String node,
  }) => Stack(
    children: [
      _qr(l10n, invoice, node: node),
      Positioned(
        left: 0,
        top: 0,
        child: const SizedBox(
          width: 1,
          height: 1,
        ).withAutomationId(AutomationIds.bondInvoiceText, label: invoice),
      ),
    ],
  );

  /// The bond pays the order's node: its face in the centre (#851).
  Widget _qr(AppLocalizations l10n, String invoice, {required String node}) =>
      Center(
        child: OrderNodeQr(
          data: invoice,
          nodePubkey: node,
          semanticsLabel: l10n.invoiceQrSemantics(invoice),
        ),
      );

  /// The way out of the window: a taker's cancel, a maker's abandon.
  Widget _leaveLink(AppLocalizations l10n, {required bool maker}) =>
      InvoiceCancelLink(
        label: maker ? l10n.bondDontPublish : l10n.bondDontTake,
        // It cancels the take or the unpublished order (DS-CMP-20).
        danger: true,
        onPressed: _canceling ? null : () => _confirmLeave(maker: maker),
      ).withAutomationId(AutomationIds.bondCancel);

  List<Widget> _footer(
    AppLocalizations l10n,
    String invoice, {
    required bool maker,
  }) {
    final book = OrderBookPalette.of(context);
    if (_waiting) {
      return [
        Center(child: CircularProgressIndicator(color: book.lime)),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.waitingForPaymentConfirmation,
          textAlign: TextAlign.center,
          style: TextStyle(color: book.textSecondary),
        ),
      ];
    }
    return [
      InvoicePaymentActions(
        copyLeads: copyLeadsInvoice(
          isWeb: ref.watch(invoiceOnWebProvider),
          noWalletApp: _noWalletApp,
        ),
        copied: _copiedTimer != null,
        onCopy: () => _copy(invoice),
        onOpenWallet: () => _openWallet(invoice),
        onShare: () => _share(invoice),
      ),
      const SizedBox(height: 4),
      _leaveLink(l10n, maker: maker),
    ];
  }

  /// The wallet pays: one button, the fallback to manual payment lives in
  /// the widget, the cancel link stays. The QR above carries the bolt11 for
  /// automation in both states, so the widget does not.
  List<Widget> _nwcFooter(
    AppLocalizations l10n,
    String invoice, {
    required int amountSats,
    required bool maker,
  }) {
    if (_waiting) return _footer(l10n, invoice, maker: maker);
    return [
      NwcPaymentWidget(
        bolt11: invoice,
        amountSats: amountSats,
        // The screen's QR carries the bolt11 as `bond.invoice.text`.
        invoiceAutomationId: null,
        onPaymentSuccess: _onPaymentDetected,
        onFallbackToManual: (_) => setState(() => _manualMode = true),
      ),
      const SizedBox(height: 4),
      _leaveLink(l10n, maker: maker),
    ];
  }

  /// A row without its bolt11: restored on a fresh device. The daemon
  /// answers a taker's retake from the same key with the same invoice; a
  /// maker has no such re-request upstream (docs/ANTI_ABUSE_BOND.md §6.5),
  /// so that order can only be abandoned or left to expire.
  Widget _missingInvoice(
    AppLocalizations l10n,
    PreferredSizeWidget appBar, {
    required bool maker,
  }) {
    final book = OrderBookPalette.of(context);
    return Scaffold(
      backgroundColor: book.bg,
      appBar: appBar,
      body: _withId(
        Padding(
          padding: const EdgeInsets.all(kInvoiceGutter),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                maker ? l10n.bondInvoiceMissingMaker : l10n.bondInvoiceMissing,
                textAlign: TextAlign.center,
                style: TextStyle(color: book.textSecondary),
              ),
              const SizedBox(height: 16),
              if (!maker)
                InvoicePrimaryButton(
                  icon: Icons.refresh,
                  label: l10n.bondRequestAgain,
                  busy: _requesting,
                  onPressed: _requesting ? null : _requestAgain,
                ),
              const SizedBox(height: 4),
              _leaveLink(l10n, maker: maker),
            ],
          ),
        ),
      ),
    );
  }

  /// [body] under the order's ID card, for the states without the payable
  /// screen's card (DS-CMP-22).
  Widget _withId(Widget body) => InvoiceOrderIdBody(
    orderId: widget.orderId,
    automationId: AutomationIds.bondOrderId,
    child: body,
  );

  Future<void> _closeExpiredWindow() async {
    try {
      final closed = await ref.read(closeExpiredBondWindowProvider)(
        widget.orderId,
      );
      if (closed && mounted) refreshTrades(ref);
    } catch (e) {
      debugPrint('[PayBondInvoiceScreen] expiry sweep failed: $e');
    }
  }

  /// The window ran out unpaid: a taker's order went back to the book, a
  /// maker's was never published (the core wipes the row either way); a way
  /// back, never a dead QR.
  Widget _expired(AppLocalizations l10n, {required bool maker}) {
    // The core closes the window on its next sweep; asking it now keeps the
    // row from lingering as "pay deposit" in My Trades until then.
    if (!_sweptExpired) {
      _sweptExpired = true;
      unawaited(_closeExpiredWindow());
    }
    return InvoiceTimeUpView(
      title: l10n.bondExpiredTitle,
      body: maker ? l10n.bondExpiredBodyMaker : l10n.bondExpiredBody,
      actionLabel: l10n.invoiceBackToBook,
      onAction: () {
        _navigated = true;
        refreshTrades(ref);
        context.go(AppRoute.home);
      },
    );
  }
}
