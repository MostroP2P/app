//! The node's proof of the buyer's payout (#978): the invoice it paid, the
//! payment preimage and the sats, carried by `purchase-completed` since
//! MostroP2P/mostro-core#197.
//!
//! Neither the node nor mostro-core checks the proof, so the app does: the
//! invoice must be a well-formed, correctly signed BOLT11 invoice whose
//! payment hash is the SHA-256 of the preimage. A proof that passes names the
//! invoice that was paid without taking the node's word for it: the payee
//! reveals the preimage only when it is paid.
//!
//! What a passing proof shows is that the preimage belongs to the invoice.
//! It shows the payment only for an invoice this device recorded sending:
//! whoever signs an invoice can produce its preimage, so for any other
//! invoice it is the node's word ([`crate::mostro::payout_route::with_proof`]).
//!
//! A refusal says what failed and nothing else: the invoice and the preimage
//! never reach the logs.

use mostro_core::message::PayoutProof;
use sha2::{Digest, Sha256};

/// A proof that passed [`verify`].
#[derive(Clone, PartialEq, Eq)]
pub(crate) struct VerifiedProof {
    /// The BOLT11 invoice the node paid, without a `lightning:` prefix.
    pub payment_request: String,
    /// Lower-case hex: the invoice's payment hash, and the preimage's
    /// SHA-256.
    pub payment_hash: String,
    /// Lower-case hex, 32 bytes.
    pub preimage: String,
    /// The sats the buyer received, routing fees excluded: the signed
    /// invoice's amount, or the node's word when the invoice carries none.
    pub amount_sats: u64,
}

/// Leaves out the invoice and the preimage, so a proof logged by mistake
/// gives away neither.
impl std::fmt::Debug for VerifiedProof {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.debug_struct("VerifiedProof")
            .field("payment_hash", &self.payment_hash)
            .field("amount_sats", &self.amount_sats)
            .finish_non_exhaustive()
    }
}

/// Why [`verify`] refused a proof.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(crate) enum ProofRejection {
    /// Not a well-formed, correctly signed BOLT11 invoice.
    Invoice,
    /// Not 32 bytes of hex, or all zeros: what a node reports as the
    /// preimage of a payment that has not settled.
    Preimage,
    /// The preimage does not hash to the invoice's payment hash.
    Mismatch,
    /// Not a positive number of sats.
    Amount,
}

/// `proof` once checked, or what is wrong with it.
pub(crate) fn verify(proof: &PayoutProof) -> Result<VerifiedProof, ProofRejection> {
    // `bolt11_facts` strips a `lightning:` prefix itself: handed the raw
    // text, it checks the very invoice returned below, and a doubled prefix
    // fails instead of being kept. Parsing checks the signature too.
    let invoice = crate::api::invoice::bolt11_facts(&proof.payment_request)
        .ok_or(ProofRejection::Invoice)?;
    let payment_request = crate::api::invoice::normalize(&proof.payment_request);
    let preimage = hex::decode(proof.preimage.trim())
        .ok()
        .filter(|bytes| bytes.len() == 32 && bytes.iter().any(|&b| b != 0))
        .ok_or(ProofRejection::Preimage)?;
    if hex::encode(Sha256::digest(&preimage)) != invoice.payment_hash {
        return Err(ProofRejection::Mismatch);
    }
    let claimed = u64::try_from(proof.amount)
        .ok()
        .filter(|&sats| sats > 0)
        .ok_or(ProofRejection::Amount)?;
    // The signed amount wins over the node's: it is what the payee asked.
    let amount_sats = match invoice.amount_sats {
        Some(signed) if signed != claimed => {
            log::warn!(
                "[payout] proof amount {claimed} differs from its invoice's {signed}: \
                 showing the invoice's"
            );
            signed
        }
        Some(signed) => signed,
        None => claimed,
    };
    Ok(VerifiedProof {
        payment_request: payment_request.to_string(),
        payment_hash: invoice.payment_hash,
        preimage: hex::encode(preimage),
        amount_sats,
    })
}

#[cfg(test)]
pub(crate) mod tests {
    use super::*;
    use bitcoin::hashes::{sha256, Hash};
    use bitcoin::secp256k1::{Secp256k1, SecretKey};
    use lightning_invoice::{Currency, InvoiceBuilder, PaymentSecret};
    use std::time::Duration;

    pub(crate) const PREIMAGE: [u8; 32] = [0x5e; 32];

    /// A regtest invoice for `preimage`, signed by a fixed key, asking for
    /// `sats` or for no amount.
    pub(crate) fn signed_invoice(preimage: [u8; 32], sats: Option<u64>) -> String {
        let key = SecretKey::from_slice(&[0x11; 32]).unwrap();
        let builder = InvoiceBuilder::new(Currency::Regtest)
            .description("payout".to_string())
            .payment_hash(sha256::Hash::hash(&preimage))
            .payment_secret(PaymentSecret([0x42; 32]))
            .duration_since_epoch(Duration::from_secs(1_700_000_000))
            .min_final_cltv_expiry_delta(144);
        let builder = match sats {
            Some(sats) => builder.amount_milli_satoshis(sats * 1000),
            None => builder,
        };
        builder
            .build_signed(|hash| Secp256k1::new().sign_ecdsa_recoverable(hash, &key))
            .unwrap()
            .to_string()
    }

    fn proof(payment_request: String, preimage: String, amount: i64) -> PayoutProof {
        PayoutProof {
            payment_request,
            preimage,
            amount,
        }
    }

    #[test]
    fn a_preimage_that_hashes_to_the_invoice_is_accepted() {
        let invoice = signed_invoice(PREIMAGE, Some(150_000));
        let verified = verify(&proof(invoice.clone(), hex::encode(PREIMAGE), 150_000)).unwrap();
        assert_eq!(verified.payment_request, invoice);
        assert_eq!(verified.preimage, hex::encode(PREIMAGE));
        assert_eq!(verified.payment_hash, hex::encode(Sha256::digest(PREIMAGE)));
        assert_eq!(verified.amount_sats, 150_000);
    }

    /// The node's word is the amount when the invoice carries none.
    #[test]
    fn an_invoice_without_amount_takes_the_proofs() {
        let invoice = signed_invoice(PREIMAGE, None);
        let verified = verify(&proof(invoice, hex::encode(PREIMAGE), 98_500)).unwrap();
        assert_eq!(verified.amount_sats, 98_500);
    }

    /// Hex and BOLT11 are case-insensitive, and a `lightning:` URI is the
    /// same invoice: what is kept is the invoice without the prefix and the
    /// preimage in lower-case hex.
    #[test]
    fn the_spelling_of_the_proof_does_not_matter() {
        let invoice = signed_invoice(PREIMAGE, Some(1_000));
        let sent = format!("lightning:{}", invoice.to_uppercase());
        let verified = verify(&proof(sent.clone(), hex::encode_upper(PREIMAGE), 1_000)).unwrap();
        assert_eq!(verified.payment_request, invoice.to_uppercase());
        assert_eq!(verified.preimage, hex::encode(PREIMAGE));
    }

    /// A proof that says another amount than its invoice is shown with the
    /// invoice's: the node's figure is not signed by anyone.
    #[test]
    fn the_invoice_amount_wins_over_the_proofs() {
        let invoice = signed_invoice(PREIMAGE, Some(98_500));
        let verified = verify(&proof(invoice, hex::encode(PREIMAGE), 100_000)).unwrap();
        assert_eq!(verified.amount_sats, 98_500);
    }

    /// One `lightning:` prefix is a URI; two are not an invoice, and what is
    /// returned is always the invoice without any.
    #[test]
    fn a_doubled_prefix_is_not_an_invoice() {
        let invoice = signed_invoice(PREIMAGE, Some(1_000));
        assert_eq!(
            verify(&proof(
                format!("lightning:lightning:{invoice}"),
                hex::encode(PREIMAGE),
                1_000
            )),
            Err(ProofRejection::Invoice)
        );
    }

    #[test]
    fn the_preimage_of_another_invoice_is_refused() {
        let invoice = signed_invoice([0x01; 32], Some(1_000));
        assert_eq!(
            verify(&proof(invoice, hex::encode(PREIMAGE), 1_000)),
            Err(ProofRejection::Mismatch)
        );
    }

    /// LND reports the preimage of a payment that has not settled as 64
    /// zeros (MostroP2P/mostro#1171).
    #[test]
    fn a_preimage_that_is_not_32_bytes_of_hex_is_refused() {
        let invoice = signed_invoice(PREIMAGE, Some(1_000));
        for preimage in [
            String::new(),
            "0".repeat(64),
            hex::encode([0x5e; 31]),
            hex::encode([0x5e; 33]),
            format!("{}zz", &hex::encode(PREIMAGE)[2..]),
        ] {
            assert_eq!(
                verify(&proof(invoice.clone(), preimage.clone(), 1_000)),
                Err(ProofRejection::Preimage),
                "{preimage:?}"
            );
        }
    }

    #[test]
    fn what_is_not_an_invoice_is_refused() {
        let preimage = hex::encode(PREIMAGE);
        for invoice in ["", "buyer@example.com", "lnbcrt1garbage"] {
            assert_eq!(
                verify(&proof(invoice.to_string(), preimage.clone(), 1_000)),
                Err(ProofRejection::Invoice),
                "{invoice:?}"
            );
        }
    }

    #[test]
    fn an_amount_that_is_not_positive_is_refused() {
        let invoice = signed_invoice(PREIMAGE, Some(1_000));
        for amount in [0, -1_000] {
            assert_eq!(
                verify(&proof(invoice.clone(), hex::encode(PREIMAGE), amount)),
                Err(ProofRejection::Amount),
                "{amount}"
            );
        }
    }

    #[test]
    fn debug_leaves_out_the_invoice_and_the_preimage() {
        let invoice = signed_invoice(PREIMAGE, Some(1_000));
        let verified = verify(&proof(invoice.clone(), hex::encode(PREIMAGE), 1_000)).unwrap();
        let shown = format!("{verified:?}");
        assert!(!shown.contains(&hex::encode(PREIMAGE)), "{shown}");
        assert!(!shown.contains(&invoice), "{shown}");
        assert!(shown.contains(&verified.payment_hash), "{shown}");
    }
}
