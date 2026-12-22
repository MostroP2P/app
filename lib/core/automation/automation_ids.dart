/// Stable semantic identifiers for UI automation (Mortsom automation
/// contract). Every actionable control and business-critical state carries
/// one of these through `Semantics(identifier: ...)`; on Android they surface
/// as the accessibility `resource-id`, so black-box drivers can locate them
/// without depending on localized text or widget hierarchy.
///
/// Rules (see `docs/automation-contract.md`):
///  * identifiers are namespaced `<area>.<screen-or-flow>.<control>`;
///  * an identifier is a product contract: renaming or removing one requires
///    coordinated review with the automation owners;
///  * dynamic identifiers use the helpers below so their shape is documented
///    in one place;
///  * where a screen exists in the classic app too, the identifier is the
///    same string, so both applications speak one vocabulary.
///
/// The mirror on the harness side is
/// `crates/app-adapters/mobile-v2/src/selectors.rs` in Mortsom, whose
/// contract test reads this file and fails when the two drift apart.
class AutomationIds {
  AutomationIds._();

  // Environment
  static const String envMarker = 'env.marker';

  // App bar / navigation
  static const String appBarDrawer = 'appbar.drawer';
  static const String appBarBack = 'appbar.back';
  static const String navOrderBook = 'nav.order_book';
  static const String navTrades = 'nav.trades';
  static const String navChat = 'nav.chat';
  static const String drawerAccount = 'drawer.account';
  static const String drawerSettings = 'drawer.settings';
  static const String drawerAbout = 'drawer.about';
  static const String drawerSupport = 'drawer.support';

  // Onboarding — the walkthrough, then the first run's node choice.
  static const String walkthroughBack = 'onboarding.walkthrough.back';
  static const String walkthroughSkip = 'onboarding.walkthrough.skip';
  static const String walkthroughNext = 'onboarding.walkthrough.next';
  static const String walkthroughDone = 'onboarding.walkthrough.done';
  // The node choice keeps v1's ids (community selector), so a suite that
  // drives one app drives the other.
  static const String communityDone = 'onboarding.community.done';
  static const String communitySkip = 'onboarding.community.skip';
  static String communityCard(String pubkey) =>
      'onboarding.community.card.$pubkey';

  // Key management (account screen)
  static const String keysGenerate = 'keys.generate';
  static const String keysGenerateConfirm = 'keys.generate.confirm';
  static const String keysGenerateCancel = 'keys.generate.cancel';
  static const String keysImport = 'keys.import';
  // The warning shown before a generate or an import while the current
  // identity still has escrow, bonds or trades in flight (issue #533).
  static const String keysFundsAtRiskKeep = 'keys.funds_at_risk.keep';
  static const String keysFundsAtRiskContinue = 'keys.funds_at_risk.continue';

  /// Readout: the identity's full public key, for a driver to prove the
  /// identity it onboarded is the one the app still holds.
  static const String keysPublicKey = 'keys.public_key';
  static const String keysSeedReveal = 'keys.seed.reveal';
  // There is deliberately no identifier for the mnemonic itself. A stable
  // readout would put the seed phrase in the accessibility tree, where any
  // accessibility service on the device can read it, and no Mortsom scenario
  // needs it: identities are generated in the app, never transcribed.

  // Settings
  static const String settingsMostroNode = 'settings.mostro_node';
  static const String settingsMostroNodePubkey = 'settings.mostro_node.pubkey';
  static const String settingsRelays = 'settings.relays';
  static const String settingsRelaysAdd = 'settings.relays.add';
  static const String settingsRelaysAddUrl = 'settings.relays.add.url';
  static const String settingsRelaysAddConfirm = 'settings.relays.add.confirm';
  static const String settingsRelaysAddCancel = 'settings.relays.add.cancel';
  static const String settingsWallet = 'settings.wallet';

  /// Row of a configured relay in the relays card.
  static String settingsRelayItem(String url) =>
      'settings.relays.item.${_normalizeRelayUrl(url)}';

  /// Delete control of a configured relay.
  static String settingsRelayDelete(String url) =>
      'settings.relays.item.${_normalizeRelayUrl(url)}.delete';

  /// A relay URL reaches the UI with and without a trailing slash and both
  /// name the same relay, so the identifier normalizes it. Without a URL key
  /// every delete control would share one identifier and automation could not
  /// pick a relay to remove.
  static String _normalizeRelayUrl(String url) =>
      url.trim().replaceAll(RegExp(r'/+$'), '');

  // Mostro node selector (bottom sheet)
  static const String nodeCustomPubkey = 'node.custom.pubkey';
  static const String nodeCustomName = 'node.custom.name';
  static const String nodeCustomConfirm = 'node.custom.confirm';
  static const String nodeCustomCancel = 'node.custom.cancel';
  static const String nodeAddCustom = 'node.add_custom';
  static const String nodeAddCustomCancel = 'node.add_custom.cancel';

  /// Card of one node in the selector list. A user-added node is removed by
  /// long-pressing its card (confirmation dialog), so there is no separate
  /// delete control.
  static String nodeItem(String pubkey) => 'node.item.$pubkey';

  // Wallet / NWC
  //
  // Handoff 10c folded the connect and settings screens into one, so there is
  // no separate "connect from wallet settings" control any more: the single
  // connect CTA is [walletNwcConnect].
  static const String walletSettingsDisconnect = 'wallet.settings.disconnect';
  static const String walletNwcUri = 'wallet.nwc.uri';
  static const String walletNwcPaste = 'wallet.nwc.paste';
  static const String walletNwcConnect = 'wallet.nwc.connect';
  static const String walletConnection = 'wallet.connection';

  /// Machine values of the [walletConnection] readout.
  static const String walletConnected = 'connected';
  static const String walletDisconnected = 'disconnected';

  // Order book and creation.
  //
  // The two book tabs are named by their visible label, not by the orders
  // they list: the "Buy BTC" tab lists *sell* orders (the taker buys). A
  // driver looking for a side picks the tab that lists it.
  static const String orderBookTabBuy = 'order.book.tab.buy';
  static const String orderBookTabSell = 'order.book.tab.sell';
  static const String orderAddFab = 'order.add.fab';
  static const String orderAddBuy = 'order.add.buy';
  static const String orderAddSell = 'order.add.sell';
  static const String orderCreateCurrency = 'order.create.currency';
  static const String orderCreateCurrencySearch =
      'order.create.currency.search';
  static const String orderCreateFiatAmount = 'order.create.fiat_amount';
  // The screen's own `Buy BTC | Sell BTC` control: the side can be switched
  // after arriving from the order book's create button.
  static const String orderCreateSideBuy = 'order.create.side.buy';
  static const String orderCreateSideSell = 'order.create.side.sell';
  // Range orders: the `Single | Range` control replaces the single amount
  // with a min/max pair. [orderCreateRange] names the whole control; the two
  // segments are addressable on their own.
  static const String orderCreateRange = 'order.create.range';
  static const String orderCreateAmountSingle = 'order.create.amount.single';
  static const String orderCreateAmountRange = 'order.create.amount.range';
  static const String orderCreateFiatMin = 'order.create.fiat_min';
  static const String orderCreateFiatMax = 'order.create.fiat_max';
  // Payment methods live on their own screen, opened by the `Add` chip. The
  // free-text field is the one an automated driver can fill with an
  // arbitrary method; `custom_add` turns it into a chip.
  static const String orderCreatePaymentMethodAdd =
      'order.create.payment_method.add';
  static const String orderCreatePaymentMethodSearch =
      'order.create.payment_method.search';
  static const String orderCreatePaymentMethod = 'order.create.payment_method';
  static const String orderCreatePaymentMethodCustomAdd =
      'order.create.payment_method.custom_add';
  // Dashed row at the end of the list that opens the free-text sheet, and
  // the bottom bar's button, the only way the selection reaches the form.
  static const String orderCreatePaymentMethodCustomOpen =
      'order.create.payment_method.custom_open';
  static const String orderCreatePaymentMethodsConfirm =
      'order.create.payment_methods.confirm';
  // `Market | Fixed` control, as a whole and per segment. Fixed is disabled
  // while a range order is being written.
  static const String orderCreatePriceType = 'order.create.price_type';
  static const String orderCreatePriceMarket = 'order.create.price.market';
  static const String orderCreatePriceFixed = 'order.create.price.fixed';
  // The premium figure; tapping it opens the numeric keyboard in place.
  static const String orderCreatePremium = 'order.create.premium';
  static const String orderCreateSatsAmount = 'order.create.sats_amount';
  static const String orderCreateSubmit = 'order.create.submit';
  static const String orderCreateCancel = 'order.create.cancel';
  static const String orderConfirmHome = 'order.confirm.home';

  /// My Order while the maker's anti-abuse deposit is outstanding: opens
  /// the pay-bond screen.
  static const String myOrderPayBond = 'order.payBond';

  /// Row of an order in the public order book.
  static String orderBookItem(String orderId) => 'order.book.item.$orderId';

  /// Currency option in the create-order currency picker.
  ///
  /// The picker lists every supported currency, so only a handful are built
  /// at a time: narrow the list through [orderCreateCurrencySearch] before
  /// looking for one. `search` is not a currency code, so the two identifiers
  /// cannot collide.
  static String orderCreateCurrencyOption(String code) =>
      'order.create.currency.$code';

  /// One method in the payment-method picker. Methods carry spaces and
  /// punctuation, which the identifier keeps verbatim.
  static String orderCreatePaymentMethodOption(String method) =>
      'order.create.payment_method.$method';

  // Take order — v2 asks the fiat amount on the same screen (range orders).
  static const String orderTakeAmount = 'order.take.amount';
  static const String orderTakeAmountConfirm = 'order.take.amount.confirm';
  static const String orderTakeConfirm = 'order.take.confirm';

  /// Where a buyer's sats go (#823), shown when a default Lightning address
  /// is set: opens the choice for this trade.
  static const String orderTakePayout = 'order.take.payout';

  // Trade detail
  static const String orderId = 'order.id';
  static const String orderStatus = 'order.status';
  static const String tradePayInvoice = 'trade.payInvoice';
  static const String tradePayBond = 'trade.payBond';

  /// Readout: the payout claim banner on the trade detail, labelled with the
  /// claim's phase (docs/ANTI_ABUSE_BOND.md §8.3); absent without a claim.
  static const String tradeBondClaim = 'trade.bondClaim';

  /// Readout: the durable slash notice on the trade detail, labelled with
  /// the cause (`dispute` / `timeout`); absent unless this user's bond was
  /// slashed.
  static const String tradeBondSlashed = 'trade.bondSlashed';
  static const String tradeCancelRequest = 'trade.cancelRequest';

  /// Readout: where this device sent the buyer's sats (#823), labelled with
  /// what became of the destination shown first (`submitted`, `retrying`,
  /// `failed`, `rejected`, `replaced`, `paid`, `maybe-paid`, `unpaid`,
  /// `proof-refused`), or `scheduled` before the payout starts; absent when
  /// none is known here.
  static const String tradePayout = 'trade.payout';
  static const String bondSlashedViewPolicy = 'bond.slashed.viewPolicy';

  /// Present only while the slashed trade's row still exists (a timeout
  /// slash wipes it): opens the trade detail.
  static const String bondSlashedViewTrade = 'bond.slashed.viewTrade';
  static const String bondSlashedClose = 'bond.slashed.close';
  static const String tradeBondClaimOpen = 'trade.bondClaim.open';
  static const String tradeAddInvoice = 'trade.addInvoice';
  static const String tradeFiatSent = 'trade.fiatSent';
  static const String tradeRelease = 'trade.release';
  static const String tradeReleaseConfirm = 'trade.release.confirm';
  static const String tradeCancel = 'trade.cancel';
  static const String tradeCancelConfirm = 'trade.cancel.confirm';
  static const String tradeDispute = 'trade.dispute';
  static const String tradeDisputeConfirm = 'trade.dispute.confirm';
  static const String tradeRateSubmit = 'trade.rate.submit';
  static const String tradeRateClose = 'trade.rate.close';
  static const String tradeViewDispute = 'trade.dispute.view';

  /// Dispute chat: sends the solver the peer chat key, behind a confirmation.
  static const String disputeShareKey = 'dispute.shareKey';
  static const String disputeShareKeyConfirm = 'dispute.shareKey.confirm';
  static const String disputeShareKeyCancel = 'dispute.shareKey.cancel';
  static const String tradeClose = 'trade.close';

  /// Star [score] (1-5) on the rating screen.
  static String tradeRateStar(int score) => 'trade.rate.star.$score';

  /// Row of a trade in the My Trades list.
  static String tradesItem(String orderId) => 'trades.item.$orderId';

  /// My Trades, loaded with nothing to show under the current filter.
  static const String tradesEmpty = 'trades.empty';

  /// My Trades could not be loaded. With neither this, [tradesEmpty] nor a
  /// [tradesItem] row on screen, the list is still loading.
  static const String tradesError = 'trades.error';

  // Buyer invoice (NWC generated or manual) and hold-invoice payment
  static const String invoiceNwcText = 'invoice.nwc.text';
  static const String invoiceManual = 'invoice.manual';
  static const String invoiceAmount = 'invoice.amount';
  static const String invoiceOrderId = 'invoice.order_id';
  static const String invoiceText = 'invoice.text';
  static const String invoicePaste = 'invoice.paste';
  static const String invoiceScan = 'invoice.scan';
  static const String invoiceSubmit = 'invoice.submit';

  /// Readout: the app's own verdict on what is in the invoice field, as a
  /// stable word (`expires-too-soon`, `wrong-amount`, `valid`, …) — never the
  /// row's translated sentence. Absent while the verdict is still open, which
  /// is not the same as valid.
  static const String invoiceCheck = 'invoice.check';

  /// Readout: the daemon's reason for refusing the last submitted invoice.
  /// Present only after a rejection, until the next submission.
  static const String invoiceError = 'invoice.error';

  /// Readout: the last submission reached the relays and the node has not
  /// answered yet (#615). Present until the screen leaves for the trade, or
  /// the invoice field is edited, or a new submission starts.
  static const String invoiceAwaiting = 'invoice.awaiting';

  /// Readout: the node could not pay the destination given earlier and asks
  /// for a new invoice (#823). Translated prose: assert that it exists.
  static const String invoicePayoutFailed = 'invoice.payoutFailed';
  static const String invoiceCancel = 'invoice.cancel';
  static const String payInvoiceText = 'pay.invoice.text';

  // Anti-abuse bond (docs/ANTI_ABUSE_BOND.md, handoff 14a/14b)
  /// Readout: the bond bolt11, otherwise only drawn as a QR code.
  static const String bondInvoiceText = 'bond.invoice.text';
  static const String bondOrderId = 'bond.order_id';
  static const String bondExplainer = 'bond.explainer';
  static const String bondCancel = 'bond.cancel';

  /// The destructive answer of the dialog `bond.cancel` opens (DS-CMP-20).
  static const String bondCancelConfirm = 'bond.cancel.confirm';
  static const String bondRemoveFromDevice = 'bond.remove_from_device';

  // Payout claim on a slashed bond (docs/ANTI_ABUSE_BOND.md §6.4)
  static const String bondClaimOrderId = 'bond.claim.order_id';

  /// Readout: the share on offer, in sats.
  static const String bondClaimAmount = 'bond.claim.amount';

  /// Readout: the claim's phase (`pending`, `submitted`, `acknowledged`,
  /// `completed`, `expired`), the clock applied.
  static const String bondClaimStatus = 'bond.claim.status';
  static const String bondClaimText = 'bond.claim.text';
  static const String bondClaimSubmit = 'bond.claim.submit';
  static const String bondClaimManual = 'bond.claim.manual';
  static const String payOrderId = 'pay.order_id';
  static const String payNwc = 'pay.nwc';
  static const String payCancel = 'pay.cancel';

  /// Readout: why the connected wallet did not pay, above the manual QR
  /// the seller fell back to (#955): `insufficient-balance`,
  /// `quota-exceeded`, `restricted`, `payment-failed`, `timeout`, `other`.
  static const String payNwcError = 'pay.nwc.error';

  // Reputation portability (#674)
  static const String settingsReputation = 'settings.reputation';
  static const String reputationOpenImport = 'reputation.open_import';
  static const String reputationExport = 'reputation.export';
  static const String reputationExportConfirm = 'reputation.export.confirm';
  static const String reputationExported = 'reputation.export.result';
  static const String reputationRebindInput = 'reputation.export.rebind';
  static const String reputationRebindIdentity = 'reputation.rebind.identity';
  static const String reputationRebindSign = 'reputation.rebind.sign';
  static const String reputationRebindSignBot = 'reputation.rebind.sign_bot';
  static const String reputationRebindConfirm = 'reputation.rebind.confirm';
  static const String reputationRebindResult = 'reputation.rebind.result';
  static const String reputationImportIdentity = 'reputation.import.identity';
  static const String reputationImportOpenBot = 'reputation.import.open_bot';
  static const String reputationImportInput = 'reputation.import.input';
  static const String reputationImportCheck = 'reputation.import.check';
  static const String reputationImportFigures = 'reputation.import.figures';
  static const String reputationImportSource = 'reputation.import.source';
  static const String reputationImportConfirm = 'reputation.import.confirm';

  // Support (#993)
  /// One of Mostro's own support links, by what it opens (`telegram`, `x`).
  static String supportGeneralLink(String kind) => 'support.general.$kind';

  /// The note shown when the active node was added by hand: the app knows no
  /// support channel of its own.
  static const String supportNoNodeChannels = 'support.no_node_channels';

  /// A support link of the active node, by what it opens (`telegram`, `x`,
  /// `instagram`, `tikTok`, `discord`, `simpleX`, `website`).
  static String supportNodeLink(String kind) => 'support.node.$kind';
}
