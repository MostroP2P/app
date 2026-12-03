//! Opening a node link (`…/#/node?mostro=<npub | hex>`, issue #949): which
//! node the link names, and whether the app may change to it.
//!
//! Anyone can write a link, and anyone can run a node and copy a trusted
//! node's kind 0 name and picture. So the one thing that decides is the
//! compiled-in trusted registry: a link may change the active node only to a
//! node in it. Everything else — a node the user added by hand included — is
//! added from Settings, never through a link.

use anyhow::{anyhow, Result};
use nostr_sdk::prelude::{PublicKey, ToBech32};

/// The node a link names, and what the app may do with it.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct NodeLinkTarget {
    /// 64-char lowercase hex.
    pub node_pubkey: String,
    /// The same key as an `npub`, the only way an untrusted node is shown:
    /// its self-declared name and picture are what an impersonator copies.
    pub node_npub: String,
    /// In the compiled-in trusted registry: the link may change to it.
    pub is_trusted: bool,
    /// Already the active node: nothing to change.
    pub is_active: bool,
}

/// Read the node a link names. `node` is the link's `mostro=` value, a
/// 64-char hex pubkey or an `npub`.
///
/// Changes nothing: no node is added, selected or fetched, and no relay is
/// asked.
///
/// **Errors**: `InvalidNodeLink` when the value is not a public key (an
/// `nsec` included).
pub fn resolve_node_link(node: String) -> Result<NodeLinkTarget> {
    target_for(&node, &crate::config::active_mostro_pubkey())
}

/// [`resolve_node_link`] against a given active node, so tests need not
/// touch the process-wide one.
fn target_for(node: &str, active_pubkey: &str) -> Result<NodeLinkTarget> {
    let hex =
        crate::api::nodes::parse_node_pubkey(node).map_err(|e| anyhow!("InvalidNodeLink: {e}"))?;
    let npub = PublicKey::from_hex(&hex)
        .map_err(|e| anyhow!("InvalidNodeLink: {e}"))?
        .to_bech32()
        .map_err(|e| anyhow!("InvalidNodeLink: {e}"))?;
    Ok(NodeLinkTarget {
        is_trusted: crate::api::nodes::is_trusted_pubkey(&hex),
        is_active: hex == active_pubkey,
        node_npub: npub,
        node_pubkey: hex,
    })
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::config::TRUSTED_MOSTRO_NODES;

    /// A valid key outside the trusted registry.
    const STRANGER: &str = "79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798";

    fn trusted() -> &'static str {
        TRUSTED_MOSTRO_NODES[0].pubkey
    }

    #[test]
    fn a_trusted_node_may_be_changed_to() {
        let target = target_for(trusted(), STRANGER).unwrap();

        assert!(target.is_trusted);
        assert!(!target.is_active);
        assert_eq!(target.node_pubkey, trusted());
    }

    #[test]
    fn a_node_outside_the_registry_is_not_trusted() {
        let target = target_for(STRANGER, trusted()).unwrap();

        assert!(!target.is_trusted);
        assert!(!target.is_active);
    }

    #[test]
    fn an_npub_names_the_same_node_as_its_hex() {
        let npub = PublicKey::from_hex(trusted()).unwrap().to_bech32().unwrap();

        let target = target_for(&format!("  {npub} "), STRANGER).unwrap();

        assert_eq!(target.node_pubkey, trusted());
        assert_eq!(target.node_npub, npub);
        assert!(target.is_trusted);
    }

    #[test]
    fn uppercase_hex_is_the_same_node() {
        let target = target_for(&trusted().to_uppercase(), STRANGER).unwrap();

        assert_eq!(target.node_pubkey, trusted());
        assert!(target.is_trusted);
    }

    #[test]
    fn the_active_node_is_reported_as_such() {
        let target = target_for(STRANGER, STRANGER).unwrap();

        assert!(target.is_active);
    }

    #[test]
    fn what_is_not_a_public_key_is_refused_by_its_marker() {
        for bad in [
            "",
            "not-a-key",
            "abcd",
            "nsec1vl029mgpspedva04g90vltkh6fvh240zqtv9k0t9af8935ke9laqsnlfe5",
        ] {
            let err = target_for(bad, STRANGER).unwrap_err();

            assert!(
                err.to_string().starts_with("InvalidNodeLink"),
                "{bad}: {err}"
            );
        }
    }
}
