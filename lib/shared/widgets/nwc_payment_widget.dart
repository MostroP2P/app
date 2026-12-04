import 'package:flutter/material.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_id.dart';
import 'package:mostro/core/automation/automation_ids.dart';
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
    final colors = Theme.of(context).extension<AppColors>();
    final green = colors?.mostroGreen ?? const Color(0xFF8CC63F);

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _paying ? null : _pay,
            icon:
                _paying
                    ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                    : const Icon(Icons.account_balance_wallet, size: 20),
            label: Text(
              _paying
                  ? AppLocalizations.of(context).payingStatus
                  : AppLocalizations.of(context).payWithWalletButton,
            ),
            style: FilledButton.styleFrom(
              backgroundColor: green,
              foregroundColor: Colors.black,
              minimumSize: const Size(0, 56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.button),
              ),
            ),
          ).withAutomationId(AutomationIds.payNwc),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          '${widget.amountSats} sats',
          style: TextStyle(color: colors?.textSecondary, fontSize: 13),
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
