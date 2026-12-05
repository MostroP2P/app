/// Forgetting the account on the old web address once it has moved (#958).
///
/// The old origin is the one the move exists to leave: any script published
/// under `mostro.network` can read what it stores. Once the account works on
/// the new address, the user can take it off this browser. It is replaced
/// with a new, empty identity through the path "Generate new user" already
/// takes, which wipes the old one's words, trades, chats and claims; leaving
/// the app with no identity at all is a state nothing else expects.
library;

import 'package:flutter/foundation.dart';

import 'package:mostro/core/services/identity_service.dart'
    show IdentityNotSaved;

class ForgetAccount {
  const ForgetAccount({
    required this.replaceIdentity,
    required this.forgetPrevious,
    required this.silenceBackupReminder,
  });

  /// Replaces the stored identity with a new one; throws, with the old one
  /// still in place, when the core refuses, and [IdentityNotSaved] when the
  /// replacement went through but storage did not take it.
  final Future<void> Function() replaceIdentity;

  /// Empties the Dart-side state of the identity just replaced.
  final Future<void> Function() forgetPrevious;

  /// The empty identity left behind is not one to back up: no reminder.
  final Future<void> Function() silenceBackupReminder;

  /// Throws when [replaceIdentity] does. On [IdentityNotSaved] the old
  /// account is already gone from the session, so its Dart-side state goes
  /// too before the error is passed on.
  Future<void> run() async {
    try {
      await replaceIdentity();
    } on IdentityNotSaved {
      await forgetPrevious();
      rethrow;
    }
    await forgetPrevious();
    try {
      await silenceBackupReminder();
    } catch (e) {
      debugPrint('[migrate] backup reminder not silenced: $e');
    }
  }
}
