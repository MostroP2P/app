import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Re-export so walkthrough_screen.dart can import backupReminderProvider
// from this file without a second import.
export 'package:mostro/features/account/providers/backup_reminder_provider.dart';

/// SharedPreferences key for the first-run flag.
const kFirstRunCompleteKey = 'firstRunComplete';

/// `true` once the user has finished the first run: the walkthrough, then the
/// node choice (picked a node or skipped to the default one).
///
/// Loaded asynchronously from SharedPreferences. Defaults to `false`
/// (first launch) when the key is absent.
final firstRunProvider =
    StateNotifierProvider<FirstRunNotifier, AsyncValue<bool>>(
      (ref) => FirstRunNotifier(),
    );

class FirstRunNotifier extends StateNotifier<AsyncValue<bool>> {
  /// When [initialValue] is provided the notifier starts with a synchronous
  /// [AsyncValue.data] so the router never enters the loading state.
  FirstRunNotifier({bool? initialValue})
    : super(
        initialValue != null
            ? AsyncValue.data(initialValue)
            : const AsyncValue.loading(),
      ) {
    if (initialValue == null) _load();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      state = AsyncValue.data(prefs.getBool(kFirstRunCompleteKey) ?? false);
    } catch (_) {
      // Fail-safe: if SharedPreferences is unavailable treat first-run as
      // complete so the router sends the user to the home screen directly.
      state = const AsyncValue.data(true);
    }
  }

  /// Mark the first run as completed. Called by the node choice, on both
  /// "Use this node" and "Skip" — not by the walkthrough, which leads to it.
  ///
  /// Callers should separately activate the backup reminder:
  ///   `ref.read(backupReminderProvider.notifier).showBackupReminder()`
  Future<void> markFirstRunComplete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(kFirstRunCompleteKey, true);
    state = const AsyncValue.data(true);
  }

  /// [markFirstRunComplete], but the first run ends for this session even
  /// when the flag cannot be saved, and the failure is rethrown for the
  /// caller to tell. For a caller that already put an account in place
  /// (#958): left unfinished, the router would send the user back to the
  /// walkthrough, and from there to an import with no funds check.
  Future<void> markFirstRunCompleteForSession() async {
    try {
      await markFirstRunComplete();
    } catch (_) {
      state = const AsyncValue.data(true);
      rethrow;
    }
  }
}
