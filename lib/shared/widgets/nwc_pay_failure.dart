import 'package:mostro/l10n/app_localizations.dart';

/// Why the connected wallet did not pay the hold invoice (#955), as the
/// seller is told above the manual QR the screen falls back to.
///
/// Read from the error the Rust NWC client reports: a NIP-47 error comes as
/// `<message> [<CODE>]`, a wallet that never answered as `NWC timeout: ...`
/// (`rust/src/nwc/client.rs`). Anything else, including a call that threw,
/// is [other].
enum NwcPayFailure {
  insufficientBalance('insufficient-balance'),
  quotaExceeded('quota-exceeded'),
  restricted('restricted'),
  paymentFailed('payment-failed'),
  timeout('timeout'),
  other('other');

  const NwcPayFailure(this.word);

  /// The machine word the `pay.nwc.error` readout carries
  /// (`docs/automation-contract.md`). Never translated.
  final String word;

  static final _code = RegExp(r'\[([A-Z_]+)\]\s*$');

  static NwcPayFailure fromError(String? error) {
    if (error == null) return other;
    if (error.startsWith('NWC timeout')) return timeout;
    return switch (_code.firstMatch(error)?.group(1)) {
      'INSUFFICIENT_BALANCE' => insufficientBalance,
      'QUOTA_EXCEEDED' => quotaExceeded,
      'RESTRICTED' => restricted,
      'PAYMENT_FAILED' => paymentFailed,
      _ => other,
    };
  }

  /// What the seller is told, with what they can do about it.
  String sentence(AppLocalizations l10n) => switch (this) {
    insufficientBalance => l10n.nwcPayFailedInsufficientBalance,
    quotaExceeded => l10n.nwcPayFailedQuotaExceeded,
    restricted => l10n.nwcPayFailedRestricted,
    paymentFailed => l10n.nwcPayFailedPaymentFailed,
    timeout => l10n.nwcPayFailedTimeout,
    other => l10n.nwcPayFailedOther,
  };
}
