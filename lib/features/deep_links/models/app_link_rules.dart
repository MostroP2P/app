/// Pure rules of reading a link that names this app's own web address or its
/// `mostro:node` form (#951) — no widgets, no providers. Whether the node a
/// link names is trusted, and whether its key is readable, is Rust's to say
/// (`rust/src/api/node_link.rs`); nothing here decides it.
library;

import 'package:mostro/features/deep_links/models/node_link_rules.dart';

/// The only host of the app's web address. Never widened: not `http`, not
/// another subdomain, not `mostro.network/app/`.
const appLinkHost = 'app.mostro.network';

/// The path of a node link: the fragment `#/node?mostro=…` on the web
/// address, and the path of `mostro:node?mostro=…`.
const _nodeSegment = 'node';

/// What an app link asks for. Only two things: a link never names an
/// arbitrary route.
sealed class AppLink {
  const AppLink();
}

/// A link to a node, to be handed to the node link screen as written.
final class NodeAppLink extends AppLink {
  const NodeAppLink(this.node);

  /// The `mostro=` value, untouched: Rust reads it.
  final String node;

  @override
  bool operator ==(Object other) => other is NodeAppLink && other.node == node;

  @override
  int get hashCode => node.hashCode;

  @override
  String toString() => 'NodeAppLink($node)';
}

/// The address is the app's, but names nothing the app opens: Book.
final class BookAppLink extends AppLink {
  const BookAppLink();

  @override
  bool operator ==(Object other) => other is BookAppLink;

  @override
  int get hashCode => 0;

  @override
  String toString() => 'Book';
}

/// What [raw] asks for, or `null` when it is not an app link and is left to
/// whatever else reads links (the `mostro:` order link).
///
/// Two forms are the app's:
///
/// - `https://app.mostro.network/…` — scheme `https` and that host exactly, no
///   user info, no port other than 443. The host is claimed whole, so any path
///   reaches the app; the path is ignored. The only fragment it honours is
///   `#/node?mostro=<key>`; any other fragment, or none, is [BookAppLink].
/// - `mostro:node?mostro=<key>` (or `mostro://node?…`).
///
/// A node link whose `mostro` is missing, blank or given more than once is
/// [BookAppLink], never a guess at which key was meant.
AppLink? parseAppLink(String raw) {
  final Uri uri;
  try {
    uri = Uri.parse(raw.trim());
  } on FormatException {
    return null;
  }
  return switch (uri.scheme) {
    'https' => _webLink(uri),
    'mostro' => _nativeNodeLink(uri),
    _ => null,
  };
}

AppLink? _webLink(Uri uri) {
  if (uri.host != appLinkHost || uri.userInfo.isNotEmpty) return null;
  if (uri.hasPort && uri.port != 443) return null;
  return _nodeFromFragment(uri.fragment) ?? const BookAppLink();
}

/// The node link a fragment is, or `null` for any other fragment.
AppLink? _nodeFromFragment(String fragment) {
  try {
    final inner = Uri.parse(fragment);
    // A path and a query, nothing that reads as another address.
    if (inner.hasScheme || inner.hasAuthority) return null;
    if (inner.path != '/$_nodeSegment') return null;
    return _nodeOf(inner);
  } on FormatException {
    return null;
  }
}

AppLink? _nativeNodeLink(Uri uri) {
  // `mostro:node?…` keeps `node` as the path; `mostro://node?…` makes it the
  // host. An order link's first segment is a UUID, so neither collides.
  final isNode =
      uri.hasAuthority
          ? uri.host == _nodeSegment &&
              uri.userInfo.isEmpty &&
              !uri.hasPort &&
              (uri.path == '' || uri.path == '/')
          : uri.path == _nodeSegment;
  return isNode ? _nodeOf(uri) ?? const BookAppLink() : null;
}

/// The node `mostro=` names, if exactly one non-blank value does.
AppLink? _nodeOf(Uri uri) {
  final List<String>? values;
  try {
    values = uri.queryParametersAll[nodeLinkParameter];
  } on FormatException {
    return null;
  }
  if (values == null || values.length != 1) return null;
  return values.single.trim().isEmpty ? null : NodeAppLink(values.single);
}
