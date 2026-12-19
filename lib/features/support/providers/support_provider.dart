import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mostro/features/about/providers/mostro_node_provider.dart';
import 'package:mostro/src/rust/api/support.dart';

/// The general support group and the active node's own channels. Rust
/// decides which channels a node has; this only names the node, and follows
/// it when the user switches.
final supportInfoProvider = FutureProvider.autoDispose<SupportInfo>((ref) {
  final pubkey = ref.watch(activeMostroPubkeyProvider);
  return getSupportInfo(nodePubkey: pubkey);
});
