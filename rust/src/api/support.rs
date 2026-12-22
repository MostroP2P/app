//! The Support screen (issue #993): Mostro's own support channels, and the
//! support channels of the node the user is on.
//!
//! The channels are compiled in, copied by hand from mostro.community
//! (`crate::config::TRUSTED_MOSTRO_NODES`). Nothing is fetched and nothing
//! comes from a node's kind 0 profile: a support link that can change from
//! outside the app is a phishing vector, and anyone can run a node that
//! copies a trusted node's profile. So only a trusted community has channels
//! of its own. The default node needs none: Mostro's channels give its
//! support. A node added by hand gets Mostro's channels and a note.

use crate::config::{SupportChannel, TrustedNodeConfig};

/// What a support link opens.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum SupportLinkKind {
    Telegram,
    X,
    Instagram,
    TikTok,
    Discord,
    SimpleX,
    Website,
}

/// One support link: what it opens and its `https://` URL.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SupportLink {
    pub kind: SupportLinkKind,
    pub url: String,
}

/// Everything the Support screen shows.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SupportInfo {
    /// Mostro's own channels, always shown: general support, and the
    /// default node's.
    pub general: Vec<SupportLink>,
    /// The active node's own channels, in mostro.community's order with its
    /// website last. Empty for the default node and for any node outside the
    /// trusted registry.
    pub node_links: Vec<SupportLink>,
    /// The node is outside the trusted registry (added by hand): the app
    /// knows no channel of its own, and says so. False for the default node.
    pub node_is_unlisted: bool,
}

/// Mostro's channels and the support channels of the node `node_pubkey`
/// (64-char hex), the one the user is on.
///
/// The caller names the node rather than this reading the active one: Dart
/// moves to a new node before Rust hears of it, and the screen follows Dart.
/// Whether the node has channels is decided here, by the trusted registry
/// alone. Changes nothing and asks no relay.
pub fn get_support_info(node_pubkey: String) -> SupportInfo {
    support_for(&node_pubkey)
}

fn support_for(node_pubkey: &str) -> SupportInfo {
    let key = node_pubkey.trim().to_lowercase();
    let node = crate::config::TRUSTED_MOSTRO_NODES
        .iter()
        .find(|n| n.pubkey == key);
    SupportInfo {
        general: crate::config::GENERAL_SUPPORT_LINKS
            .iter()
            .map(link_of)
            .collect(),
        node_links: node.map(links_of).unwrap_or_default(),
        node_is_unlisted: node.is_none(),
    }
}

fn link_of(l: &crate::config::SupportLink) -> SupportLink {
    SupportLink {
        kind: kind_of(l.channel),
        url: l.url.to_string(),
    }
}

fn links_of(node: &TrustedNodeConfig) -> Vec<SupportLink> {
    node.support_links
        .iter()
        .map(link_of)
        .chain(node.support_website.map(|url| SupportLink {
            kind: SupportLinkKind::Website,
            url: url.to_string(),
        }))
        .collect()
}

fn kind_of(channel: SupportChannel) -> SupportLinkKind {
    match channel {
        SupportChannel::Telegram => SupportLinkKind::Telegram,
        SupportChannel::X => SupportLinkKind::X,
        SupportChannel::Instagram => SupportLinkKind::Instagram,
        SupportChannel::TikTok => SupportLinkKind::TikTok,
        SupportChannel::Discord => SupportLinkKind::Discord,
        SupportChannel::SimpleX => SupportLinkKind::SimpleX,
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::config::{DEFAULT_MOSTRO_PUBKEY, TRUSTED_MOSTRO_NODES};

    /// A valid key outside the trusted registry, as a node added by hand.
    const STRANGER: &str = "79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798";

    fn node(region: &str) -> &'static TrustedNodeConfig {
        TRUSTED_MOSTRO_NODES
            .iter()
            .find(|n| n.region.ends_with(region))
            .unwrap()
    }

    fn general() -> Vec<SupportLink> {
        vec![
            SupportLink {
                kind: SupportLinkKind::Telegram,
                url: "https://t.me/MostroP2P".into(),
            },
            SupportLink {
                kind: SupportLinkKind::X,
                url: "https://x.com/MostroP2P".into(),
            },
        ]
    }

    #[test]
    fn a_trusted_community_gets_its_channels_with_the_website_last() {
        let info = support_for(node("Argentina").pubkey);

        assert_eq!(info.general, general());
        assert_eq!(
            info.node_links
                .iter()
                .map(|l| (l.kind, l.url.as_str()))
                .collect::<Vec<_>>(),
            [
                (SupportLinkKind::Telegram, "https://t.me/lacryptaok"),
                (SupportLinkKind::X, "https://x.com/LaCryptaOk"),
                (SupportLinkKind::Discord, "https://discord.lacrypta.ar"),
                (SupportLinkKind::Website, "https://lacrypta.ar/"),
            ]
        );
        assert!(!info.node_is_unlisted);
    }

    /// The group's key is in the URL's fragment: without it the link opens
    /// no group.
    #[test]
    fn europa_gives_support_on_telegram_and_simplex() {
        let links = support_for(node("Europa").pubkey).node_links;

        assert_eq!(
            links
                .iter()
                .map(|l| (l.kind, l.url.as_str()))
                .collect::<Vec<_>>(),
            [
                (
                    SupportLinkKind::Telegram,
                    "https://t.me/MostroEuropaCommunity"
                ),
                (
                    SupportLinkKind::SimpleX,
                    "https://smp4.simplex.im/g#iK1XkR7PQtCnzgB8qD0x0n00wxMbXP6qD7854xp6EXE"
                ),
                (SupportLinkKind::Website, "https://mostroeuropa.github.io/"),
            ]
        );
    }

    #[test]
    fn the_default_node_is_supported_by_mostros_channels_without_a_note() {
        let info = support_for(DEFAULT_MOSTRO_PUBKEY);

        assert_eq!(info.general, general());
        assert!(info.node_links.is_empty());
        assert!(!info.node_is_unlisted);
    }

    #[test]
    fn a_node_added_by_hand_gets_no_channels_and_is_unlisted() {
        let info = support_for(STRANGER);

        assert_eq!(info.general, general());
        assert!(info.node_links.is_empty());
        assert!(info.node_is_unlisted);
    }

    #[test]
    fn uppercase_hex_is_the_same_node() {
        let info = support_for(&node("Cuba").pubkey.to_uppercase());

        assert!(!info.node_links.is_empty());
    }

    #[test]
    fn every_trusted_community_but_the_default_node_shows_a_channel() {
        for n in TRUSTED_MOSTRO_NODES {
            let links = support_for(n.pubkey).node_links;
            assert_eq!(
                links.is_empty(),
                n.pubkey == DEFAULT_MOSTRO_PUBKEY,
                "{}",
                n.region
            );
        }
    }
}
