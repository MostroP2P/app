import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mostro/src/rust/api/node_link.dart' as node_link_api;

/// Reads the node a node link names through the core; injectable so the node
/// link screen's outcomes can be tested without Rust.
final nodeLinkResolverProvider =
    Provider<Future<node_link_api.NodeLinkTarget> Function(String node)>(
      (ref) => (node) => node_link_api.resolveNodeLink(node: node),
    );
