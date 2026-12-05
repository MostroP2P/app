import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:mostro/core/services/identity_scoped_state.dart';
import 'package:mostro/core/services/identity_service.dart';
import 'package:mostro/features/account/providers/backup_reminder_provider.dart';
import 'package:mostro/features/migration/services/forget_account.dart';
import 'package:mostro/src/rust/api/identity.dart' as identity_api;
import 'package:mostro/src/rust/api/types.dart' show FundsAtRisk;

/// What the current identity still holds, as Account asks before replacing
/// it; the guided move reads it the same way (#958). A test replaces it.
final moveFundsAtRiskProvider = Provider<Future<List<FundsAtRisk>> Function()>(
  (ref) => identity_api.fundsAtRisk,
);

/// Opens the new address in a new tab; whether the browser took it.
final openNewAddressProvider = Provider<Future<bool> Function(Uri url)>(
  (ref) => (url) => launchUrl(url, webOnlyWindowName: '_blank'),
);

/// Forgets the account in this browser (#958). A test replaces it.
final forgetAccountProvider =
    Provider<ForgetAccount Function(ProviderContainer)>(
      (ref) => _appForgetAccount,
    );

ForgetAccount _appForgetAccount(ProviderContainer container) => ForgetAccount(
  replaceIdentity: () async {
    await IdentityService.regenerate();
  },
  forgetPrevious: () async {
    try {
      await resetIdentityScopedState(container);
    } catch (e) {
      debugPrint('[migrate] identity-scoped reset error: $e');
    }
  },
  silenceBackupReminder:
      () =>
          container.read(backupReminderProvider.notifier).markAlreadyBackedUp(),
);
