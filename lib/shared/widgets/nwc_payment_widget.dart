import 'package:flutter/material.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_id.dart';
import 'package:mostro/core/automation/automation_ids.dart';
import 'package:mostro/features/order/widgets/invoice_widgets.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/src/rust/api/nwc.dart' as nwc_api;

/// NWC auto-pay widget — single "Pay with Wallet" button.
///
/// Calls NWC pay_invoice(bolt11) via Rust bridge.
/// On success → [onPaymentSuccess]. On failure → [onFallbackToManual].
class NwcPaymentWidget extends StatefulWidget {
  const NwcPaymentWidget({
    super.key,
    required this.bolt11,
    required this.amountSats,
    required this.onPaymentSuccess,
    required this.onFallbackToManual,
    required this.invoiceAutomationId,
  });

  final String bolt11;
  final int amountSats;
  final VoidCallback onPaymentSuccess;
  final VoidCallback onFallbackToManual;

  /// Automation id of the bolt11 readout, null to omit it (the screen
  /// already exposes the invoice under its own id). Required: each screen
  /// names the id its invoice goes by.
  final String? invoiceAutomationId;

  @override
  State<NwcPaymentWidget> createState() => _NwcPaymentWidgetState();
}

class _NwcPaymentWidgetState extends State<NwcPaymentWidget> {
  bool _paying = false;

  Future<void> _pay() async {
    setState(() => _paying = true);
    try {
      final result = await nwc_api.payInvoice(bolt11: widget.bolt11);
      if (!mounted) return;
      if (result.success) {
        widget.onPaymentSuccess();
      } else {
        debugPrint('NWC payment failed: ${result.error}');
        widget.onFallbackToManual();
      }
    } catch (e) {
      debugPrint('NWC payment error: $e');
      if (!mounted) return;
      widget.onFallbackToManual();
    } finally {
      if (mounted) setState(() => _paying = false);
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
            onPressed: _paying ? null : _pay,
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
