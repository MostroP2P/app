import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mostro/core/install_source.dart' as install_source;
import 'package:mostro/src/rust/api/app_update.dart' as app_update_api;
import 'package:mostro/src/rust/api/app_update.dart' show AvailableUpdate;

/// The release newer than this build, or null (specs/007-update-notice).
///
/// Rust decides it: the answer is the stored one at once, so the notice
/// shows at launch before a relay answers, then whatever each lookup settles.
/// On web Rust always answers null.
///
/// Not `autoDispose`: the bell on every screen watches it, and it holds one
/// receiver on Rust's broadcast for the process. It describes the build this
/// install runs, not a user, so an identity change leaves it alone.
final availableUpdateProvider = StreamProvider<AvailableUpdate?>((ref) async* {
  // Subscribe before the snapshot so no answer is missed in between.
  final stream = await app_update_api.onAvailableUpdateChanged();
  try {
    yield await app_update_api.getAvailableUpdate();
  } catch (_) {
    // A snapshot that could not be read must not end the stream: the next
    // lookup's answer still arrives below.
    yield null;
  }

  while (true) {
    yield await stream.next();
  }
});

/// Whether the update notice is showing: the banner in Notifications and the
/// bell's red dot both follow it. False while loading and on an error — a
/// notice nobody can act on is worse than none.
final updateNoticeActiveProvider = Provider<bool>(
  (ref) => ref.watch(availableUpdateProvider).valueOrNull != null,
);

/// The package that installed this app, read once: it cannot change while
/// the app runs.
final installerPackageProvider = FutureProvider<String?>(
  (ref) => install_source.installerPackage(),
);
