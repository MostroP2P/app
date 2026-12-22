import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_id.dart';
import 'package:mostro/core/automation/automation_ids.dart';
import 'package:mostro/features/order/models/invoice_rules.dart';
import 'package:mostro/features/order/providers/trade_state_provider.dart';
import 'package:mostro/features/order/widgets/explanatory_note.dart';
import 'package:mostro/features/order/widgets/order_detail_cards.dart';
import 'package:mostro/features/trades/models/payout_route_rules.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/mostro_modal.dart';
import 'package:mostro/src/rust/api/types.dart'
    show PayoutDestination, PayoutFailureReason, PayoutOutcome, PayoutSource;

/// Where the buyer's sats went (#823): the destination the node paid, or the
/// one it is paying, how it was chosen, the amount, what became of it, the
/// payment hash to find it in a wallet, and every destination tried before.
/// With the node's payout proof (#978) it also shows the proof of payment,
/// and says the payment is certain only when the proof names an invoice
/// sent from here; an invoice only the node names is listed as its word.
/// While the node retries a failed payment, a note under the rows says why it
/// failed and what to do, when the node gave a reason (#1001).
///
/// Built from what this device sent (`payout_destinations`) and from the
/// node's proof, which can name an invoice not recorded here. With neither
/// it draws nothing. Shown to the buyer only.
class PayoutDestinationCard extends ConsumerWidget {
  const PayoutDestinationCard({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final route =
        ref.watch(payoutDestinationsProvider(orderId)).valueOrNull ?? const [];
    final lead = leadingDestination(route);
    if (lead == null) return const SizedBox.shrink();
    final started = payoutHasStarted(
      ref.watch(tradeStatusProvider(orderId)).valueOrNull,
      route,
    );
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: PayoutDestinationRows(route: route, started: started),
    ).withAutomationId(
      AutomationIds.tradePayout,
      merge: false,
      label: started ? outcomeMachineName(lead.outcome) : 'scheduled',
    );
  }
}

/// The rows of [PayoutDestinationCard] over [route], which holds at least
/// one destination. Each destination tried before is one row that opens in
/// place to the same details as the leading one (PR #824 review).
class PayoutDestinationRows extends StatefulWidget {
  const PayoutDestinationRows({
    super.key,
    required this.route,
    this.started = true,
  });

  final List<PayoutDestination> route;

  /// The node is paying, or tried to ([payoutHasStarted]). Before that the
  /// card only says where the sats will go: no "sending", no status.
  final bool started;

  @override
  State<PayoutDestinationRows> createState() => _PayoutDestinationRowsState();
}

class _PayoutDestinationRowsState extends State<PayoutDestinationRows> {
  /// The earlier destinations opened, by [_key].
  final Set<String> _open = {};

  static String _key(PayoutDestination d) =>
      '${d.submittedAt}|${d.destination}';

  void _toggle(PayoutDestination d) => setState(() {
    final key = _key(d);
    if (!_open.remove(key)) _open.add(key);
  });

  /// Said aloud when it lands while the card is on screen (DS-A11Y-2): the
  /// proof, which turns "Paid" into "Paid (verified)", and the reason of a
  /// failed payment, which may ask the buyer to act. A card first drawn with
  /// either says nothing.
  @override
  void didUpdateWidget(PayoutDestinationRows oldWidget) {
    super.didUpdateWidget(oldWidget);
    final was = leadingDestination(oldWidget.route);
    final now = leadingDestination(widget.route);
    if (now == null) return;
    final l10n = AppLocalizations.of(context);
    final hint = retryingHint(l10n, now);
    final hintLanded =
        hint != null && (was == null || retryingHint(l10n, was) != hint);
    final proofLanded = now.verified && !(was?.verified ?? false);
    if (!hintLanded && !proofLanded) return;
    final outcome = outcomeLabel(l10n, now);
    SemanticsService.sendAnnouncement(
      View.of(context),
      hintLanded ? '$outcome. $hint' : outcome,
      Directionality.of(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lead = leadingDestination(widget.route)!;
    final leadInvoice = invoiceDestination(lead);
    final hint = retryingHint(l10n, lead);
    final card = OrderDataCard(
      rows: [
        OrderDataRow(
          icon: Icons.bolt_rounded,
          label: switch (lead.outcome) {
            _ when !widget.started => l10n.payoutWillGoToLabel,
            PayoutOutcome.paid when lead.verified => l10n.payoutPaidToLabel,
            PayoutOutcome.paid => l10n.payoutReportedPaidToLabel,
            PayoutOutcome.maybePaid ||
            PayoutOutcome.proofRefused => l10n.payoutMaybePaidToLabel,
            PayoutOutcome.submitted ||
            PayoutOutcome.retrying => l10n.payoutSendingToLabel,
            PayoutOutcome.failed ||
            PayoutOutcome.rejected ||
            PayoutOutcome.replaced ||
            PayoutOutcome.unpaid => l10n.payoutNotPaidLabel,
          },
          value:
              leadInvoice == null
                  ? OrderDataValue(destinationLabel(l10n, lead))
                  : _CopyValue(text: destinationLabel(l10n, lead)),
          onTap:
              leadInvoice == null
                  ? null
                  : () => _copy(context, leadInvoice, l10n.payoutInvoiceCopied),
        ),
        if (widget.started)
          OrderDataRow(
            icon: Icons.info_outline_rounded,
            label: l10n.statusLabel,
            value: OrderDataValue(outcomeLabel(l10n, lead)),
          ),
        ..._details(context, l10n, lead),
        for (final claim in nodeClaims(widget.route)) ...[
          _openingRow(
            l10n.payoutNodeSaysPaidLabel,
            claim,
            Icons.receipt_long_outlined,
            destinationLabel(l10n, claim),
          ),
          if (_open.contains(_key(claim))) ..._details(context, l10n, claim),
        ],
        for (final earlier in earlierDestinations(widget.route)) ...[
          _openingRow(
            l10n.payoutTriedBeforeLabel,
            earlier,
            Icons.history_rounded,
            l10n.payoutTriedBeforeValue(
              destinationLabel(l10n, earlier),
              outcomeLabel(l10n, earlier),
            ),
          ),
          if (_open.contains(_key(earlier)))
            ..._details(context, l10n, earlier),
        ],
      ],
    );
    if (hint == null) return card;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        card,
        const SizedBox(height: 12),
        ExplanatoryNote(
          text: hint,
          icon:
              lead.failureReason == PayoutFailureReason.payeeUnreachable
                  ? Icons.wifi_off_rounded
                  : Icons.alt_route_rounded,
        ),
      ],
    );
  }

  /// `Tried before · alice@example.com · Failed ⌄`: opens or closes the
  /// destination's details in place.
  Widget _openingRow(
    String label,
    PayoutDestination d,
    IconData icon,
    String value,
  ) {
    final open = _open.contains(_key(d));
    final book = OrderBookPalette.of(context);
    return Semantics(
      expanded: open,
      child: OrderDataRow(
        icon: icon,
        label: label,
        value: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(child: OrderDataValue(value)),
            const SizedBox(width: 4),
            Icon(
              open ? Icons.expand_less : Icons.expand_more,
              size: 16,
              color: book.textTertiary,
            ),
          ],
        ),
        onTap: () => _toggle(d),
      ),
    );
  }

  /// Who chose [d], what it pays, and what identifies it in a wallet: the
  /// invoice an NWC wallet made (its name alone does not say which one) or
  /// the payment hash and the proof of payment from the node's payout proof
  /// (#978), each copied whole by its row.
  List<Widget> _details(
    BuildContext context,
    AppLocalizations l10n,
    PayoutDestination d,
  ) {
    final sats = d.amountSats?.toInt();
    final hash = d.paymentHash;
    final preimage = d.preimage;
    final invoice = separateInvoice(d);
    final notRecordedHere = d.source == PayoutSource.notRecordedHere;
    return [
      OrderDataRow(
        icon: Icons.person_outline_rounded,
        label: l10n.payoutChosenByLabel,
        value:
            notRecordedHere
                ? _InfoValue(text: sourceLabel(l10n, d.source))
                : OrderDataValue(sourceLabel(l10n, d.source)),
        onTap: notRecordedHere ? () => _explainNotRecordedHere(context) : null,
      ),
      if (sats != null)
        OrderDataRow(
          icon: Icons.account_balance_wallet_outlined,
          label: l10n.payoutAmountLabel,
          value: OrderDataValue(
            l10n.satsAmount(formatInvoiceSats(sats, l10n.localeName)),
            figures: true,
          ),
        ),
      if (invoice != null)
        OrderDataRow(
          icon: Icons.receipt_long_outlined,
          label: l10n.payoutInvoiceLabel,
          value: _CopyValue(text: shortInvoice(invoice)),
          onTap: () => _copy(context, invoice, l10n.payoutInvoiceCopied),
        ),
      if (hash != null)
        OrderDataRow(
          icon: Icons.tag_rounded,
          label: l10n.payoutHashLabel,
          value: _CopyValue(text: shortPaymentHash(hash)),
          onTap: () => _copy(context, hash, l10n.payoutHashCopied),
        ),
      if (preimage != null)
        OrderDataRow(
          icon: Icons.key_rounded,
          label: l10n.payoutPreimageLabel,
          value: _CopyValue(text: shortPaymentHash(preimage)),
          onTap: () => _copy(context, preimage, l10n.payoutPreimageCopied),
        ),
    ];
  }

  /// Why an invoice the node paid is not on this device (#978): said so it
  /// does not alarm, with the one check worth making.
  static void _explainNotRecordedHere(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    showMostroDialog<void>(
      context: context,
      builder:
          (dialogContext) => MostroDialog(
            title: l10n.payoutSourceNotRecordedHere,
            body: l10n.payoutNotRecordedHereBody,
            primary: ModalAction(
              label: l10n.okButtonLabel,
              onPressed: () => Navigator.pop(dialogContext),
            ),
          ),
    );
  }

  static void _copy(BuildContext context, String text, String confirmation) {
    Clipboard.setData(ClipboardData(text: text));
    HapticFeedback.selectionClick();
    showOrderDetailSnackBar(context, confirmation);
  }
}

/// A value whose row explains it: the text and an info icon, drawn like
/// [_CopyValue] so the row reads as one that does something when tapped.
/// The icon carries a tooltip and a semantic label (DS-CMP-7).
class _InfoValue extends StatelessWidget {
  const _InfoValue({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final more = AppLocalizations.of(context).moreInformationTooltip;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(child: OrderDataValue(text)),
        const SizedBox(width: 8),
        Tooltip(
          message: more,
          child: Icon(
            Icons.info_outline_rounded,
            size: 16,
            color: book.limeIcon,
            semanticLabel: more,
          ),
        ),
      ],
    );
  }
}

/// A shortened value that the row copies whole: figures and the copy icon,
/// as the id row draws them (DS-CMP-22).
class _CopyValue extends StatelessWidget {
  const _CopyValue({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: AppFonts.figures,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: book.textStrong,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Icon(Icons.copy_rounded, size: 16, color: book.limeIcon),
      ],
    );
  }
}
