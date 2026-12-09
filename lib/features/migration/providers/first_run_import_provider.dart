import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mostro/core/services/identity_scoped_state.dart';
import 'package:mostro/core/services/identity_service.dart';
import 'package:mostro/features/account/restore/restore_after_switch.dart';
import 'package:mostro/features/migration/services/first_run_import.dart';
import 'package:mostro/features/walkthrough/providers/first_run_provider.dart';

/// The import that ends a first run (#958), built for the screen that runs
/// it: the restore sheet opens over [context]. A test replaces it.
final firstRunImportProvider =
    Provider<FirstRunImport Function(BuildContext context)>(
      (ref) => _appFirstRunImport,
    );

/// Every step goes through the app's container, never a screen's `ref`: the
/// bridge calls take long enough for the screen to go (see the Account
/// screen's `_IdentitySwap`).
FirstRunImport _appFirstRunImport(BuildContext context) {
  final container = ProviderScope.containerOf(context, listen: false);
  return FirstRunImport(
    importWords: IdentityService.importAndStore,
    forgetPrevious: () async {
      try {
        await resetIdentityScopedState(container);
      } catch (e) {
        debugPrint('[migrate] identity-scoped reset error: $e');
      }
    },
    restore: () async {
      if (!context.mounted) return;
      await container.read(restoreAfterNodeSwitchProvider)(context);
    },
    markBackedUp: () async {
      // Cleared actively: nothing armed it on this path, but a replaced
      // identity may have (#530).
      await container
          .read(backupReminderProvider.notifier)
          .markAlreadyBackedUp();
      await container.read(backupCompletedProvider.notifier).markCompleted();
    },
    completeFirstRun:
        () =>
            container
                .read(firstRunProvider.notifier)
                .markFirstRunCompleteForSession(),
  );
}
