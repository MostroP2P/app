/// Importing an existing account as the way a first run ends (#958).
///
/// A user moving to `app.mostro.network` (or onto a new device) already has
/// 12 words. The app created a fresh identity at startup, before any screen
/// (`app_bootstrap.dart`); it holds no trade, chat or claim, so the import
/// replaces it through the same path as Account's, and the first run ends on
/// the imported account instead of on a node choice.
library;

import 'package:flutter/foundation.dart';

import 'package:mostro/core/services/identity_service.dart';

/// How a [FirstRunImport] ended once the import itself went through.
enum FirstRunImportResult {
  /// Every step stood.
  imported,

  /// The account is in place, but its backed-up state was not saved: the
  /// backup reminder may come back for words the user already holds.
  backupStateNotSaved,

  /// The account is in place, but the first run could not be marked done:
  /// the next launch shows the walkthrough again, on the imported account.
  firstRunNotSaved,
}

/// The steps of an import that ends the first run, in their order. Each is a
/// function so a test drives the order without the Rust bridge.
class FirstRunImport {
  const FirstRunImport({
    required this.importWords,
    required this.forgetPrevious,
    required this.restore,
    required this.markBackedUp,
    required this.completeFirstRun,
  });

  /// Validates [words] and replaces the loaded identity with them; throws,
  /// with nothing replaced, when they are refused — or [IdentityNotSaved],
  /// with the previous identity gone, when they could not be stored.
  final Future<void> Function(List<String> words) importWords;

  /// Empties the Dart-side state of the identity just replaced. Never fails
  /// the import: it is logged by whoever implements it.
  final Future<void> Function() forgetPrevious;

  /// Asks the node for the account's trades (the restore sheet).
  final Future<void> Function() restore;

  /// Records that the words are backed up: they came from the user.
  final Future<void> Function() markBackedUp;

  /// Marks the first run complete. Without the backup reminder the node
  /// choice arms: the user holds these words already.
  final Future<void> Function() completeFirstRun;

  /// Runs the import. Throws only when [importWords] does; from then on
  /// the account is in place, and a later step that fails is reported in the
  /// result rather than thrown.
  Future<FirstRunImportResult> run(List<String> words) async {
    try {
      await importWords(words);
    } on IdentityNotSaved {
      await forgetPrevious();
      rethrow;
    }
    // Before the restore: what it brings back belongs to the import.
    await forgetPrevious();
    await restore();

    var result = FirstRunImportResult.imported;
    try {
      await markBackedUp();
    } catch (e) {
      debugPrint('[migrate] backup state not saved: $e');
      result = FirstRunImportResult.backupStateNotSaved;
    }
    // Last: the first run ends only on an account that is in place.
    try {
      await completeFirstRun();
    } catch (e) {
      debugPrint('[migrate] first run not marked complete: $e');
      result = FirstRunImportResult.firstRunNotSaved;
    }
    return result;
  }
}
