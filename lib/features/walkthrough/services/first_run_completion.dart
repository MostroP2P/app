/// The two steps that end the first run on a node, shared by the node choice
/// and by a walkthrough opened from a trusted node link (#949). Each throws
/// on failure, for the caller to tell or route around.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mostro/features/settings/providers/mostro_nodes_provider.dart';
import 'package:mostro/features/walkthrough/providers/first_run_provider.dart';

/// Makes [pubkey] the active node, unless it already is. No restore: a first
/// run has nothing to restore (FR-058b).
Future<void> selectFirstRunNode(WidgetRef ref, String pubkey) async {
  if (ref.read(mostroPubkeyProvider) == pubkey) return;
  await ref.read(mostroNodesProvider.notifier).selectNode(pubkey);
}

/// Arms the backup reminder, then marks the first run complete. The reminder
/// first: once the first run is complete nothing comes back to arm it.
Future<void> saveFirstRunComplete(WidgetRef ref) async {
  await ref.read(backupReminderProvider.notifier).showBackupReminder();
  await ref.read(firstRunProvider.notifier).markFirstRunComplete();
}
