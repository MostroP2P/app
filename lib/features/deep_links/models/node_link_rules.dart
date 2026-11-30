/// Pure rules of opening a node link (`#/node?mostro=<npub | hex>`, #949) —
/// no widgets, no providers. Reading the key and deciding whether the node is
/// trusted live in Rust (`rust/src/api/node_link.rs`).
library;

/// The query parameter that names the node: the same name the daemon gives
/// it in an order link (`mostro=<node pubkey>`).
const nodeLinkParameter = 'mostro';

/// Why a node link did not lead to its node.
enum NodeLinkFailure {
  /// The link names no node, or what it names is not a public key.
  invalidLink,

  /// Changing to the node failed.
  nodeChangeFailed,

  /// The trades could not be read, so whether a node change would leave one
  /// behind is unknown.
  tradesUnreadable,
}
