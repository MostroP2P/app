import 'package:flutter/material.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_id.dart';
import 'package:mostro/core/automation/automation_ids.dart';
import 'package:mostro/features/order/widgets/invoice_widgets.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/nwc_pay_failure.dart';
import 'package:mostro/src/rust/api/nwc.dart' as nwc_api;
import 'package:mostro/src/rust/api/types.dart' show PaymentResult;

/// NWC auto-pay widget — single "Pay with Wallet" button.
///
/// Calls NWC pay_invoice(bolt11) via Rust bridge.
/// On success → [onPaymentSuccess]. On failure → [onFallbackToManual],
/// told why (#955).
class NwcPaymentWidget extends StatefulWidget {
  const NwcPaymentWidget({
    super.key,
    required this.bolt11,
    required this.amountSats,
    required this.onPaymentSuccess,
    required this.onFallbackToManual,
    required this.invoiceAutomationId,
    this.payInvoice,
    this.onPayingChanged,
    this.enabled = true,
  });

  final String bolt11;
  final int amountSats;
  final VoidCallback onPaymentSuccess;
  final ValueChanged<NwcPayFailure> onFallbackToManual;

  /// Automation id of the bolt11 readout, null to omit it (the screen
  /// already exposes the invoice under its own id). Required: each screen
  /// names the id its invoice goes by.
  final String? invoiceAutomationId;

  /// Asks the wallet to pay. Defaults to NWC; the screens pass
  /// `nwcPayInvoiceActionProvider`, which tests override.
  final Future<PaymentResult> Function(String bolt11)? payInvoice;

  /// Told `true` when a payment goes out and `false` once it is over, so the
  /// screen can hold back what must not race it (the cancel).
  final ValueChanged<bool>? onPayingChanged;

  /// False while the screen is doing something the payment must not race
  /// (a cancel in flight): the button does nothing.
  final bool enabled;

  @override
  State<NwcPaymentWidget> createState() => _NwcPaymentWidgetState();
}

class _NwcPaymentWidgetState extends State<NwcPaymentWidget> {
  bool _paying = false;

  void _setPaying(bool paying) {
    setState(() => _paying = paying);
    widget.onPayingChanged?.call(paying);
  }

  Future<void> _pay() async {
    _setPaying(true);
    try {
      final pay =
          widget.payInvoice ?? (bolt11) => nwc_api.payInvoice(bolt11: bolt11);
      final result = await pay(widget.bolt11);
      if (!mounted) return;
      if (result.success) {
        widget.onPaymentSuccess();
      } else {
        debugPrint('NWC payment failed: ${result.error}');
        widget.onFallbackToManual(NwcPayFailure.fromError(result.error));
      }
    } catch (e) {
      debugPrint('NWC payment error: $e');
      if (!mounted) return;
      widget.onFallbackToManual(NwcPayFailure.other);
    } finally {
      if (mounted) _setPaying(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: double.infinity,
          child: InvoicePrimaryButton(
            icon: Icons.account_balance_wallet,
            label: _paying ? l10n.payingStatus : l10n.payWithWalletButton,
            onPressed: _paying || !widget.enabled ? null : _pay,
            busy: _paying,
          ).withAutomationId(AutomationIds.payNwc),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          '${widget.amountSats} sats',
          // DS-TYP-2, DS-TYP-3: an amount is a figure.
          style: TextStyle(
            fontFamily: AppFonts.figures,
            fontWeight: FontWeight.w500,
            fontFeatures: const [FontFeature.tabularFigures()],
            color: OrderBookPalette.of(context).textSecondary,
            fontSize: 13,
          ),
        ),
      ],
    );

    // The hold invoice is never rendered on this path (the wallet pays it
    // directly), so the readout is what lets a driver correlate the payment
    // it is about to observe. It sits on the visible content because Flutter
    // drops a semantics node with an empty rect; `merge: false` keeps the
    // pay button its own node.
    return switch (widget.invoiceAutomationId) {
      final id? => content.withAutomationId(
        id,
        merge: false,
        label: widget.bolt11,
      ),
      null => content,
    };
  }
}
