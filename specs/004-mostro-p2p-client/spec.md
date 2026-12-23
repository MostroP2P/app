# Feature Specification: Mostro Mobile v2 — P2P Bitcoin Lightning Exchange

**Feature Branch**: `004-mostro-p2p-client`
**Created**: 2026-03-29
**Status**: Draft
**Input**: User description: "Build Mostro Mobile v2 — a P2P Bitcoin Lightning exchange mobile app. The complete feature specification is already documented in .specify/v1-reference/V1_FLOW_GUIDE.md. That file is the single source of truth for every screen and interaction. Follow it exactly and replicate all 23 sections."

---

## User Scenarios & Testing *(mandatory)*

### User Story 1 — First Launch & Identity Setup (Priority: P1)

A new user opens the app for the first time. The app silently generates a unique cryptographic identity (12-word BIP-39 mnemonic + derived Nostr keypair) in the background — no sign-up, no email, no KYC, no internet connection required. The mnemonic is immediately stored in the platform's secure storage (iOS Keychain / Android Keystore). Once identity creation completes, a permanent backup reminder notification is pinned to the Notifications screen. The user is shown a 6-page illustrated walkthrough explaining the app's privacy model, security guarantees, encrypted chat, and how to trade. Once completed (or skipped), the user chooses the Mostro node to trade on — every trusted node, the default node first, with the operator disclaimer — or skips the choice and keeps the default node; then they land on the order book. The nodes' data (kind 38385 settings, then their open-order counts) downloads while the walkthrough is on screen, so the choice opens filled.

The notification bell in the app bar displays a red dot (no number) as long as the user has not confirmed their backup. The bell plays a subtle left-right shake animation whenever any indicator — red dot or numbered badge — is active. The backup notification is always the first item in the Notifications list until the user explicitly confirms backup via the Account screen. Tapping that notification takes the user directly to the Account screen where the Secret Words card is displayed.

**Why this priority**: Without identity creation and onboarding, no subsequent feature can function. This is the zero-state entry point for every user. Loss of the mnemonic means permanent loss of the account.

**Independent Test**: Can be fully tested by fresh-installing the app and verifying: (a) the 6-slide walkthrough and the node choice appear only once, (b) subsequent launches skip straight to the order book, (c) the notification bell shows a red dot, shakes, and a backup reminder is pinned as the first notification, (d) tapping the notification lands on the Account screen.

**Acceptance Scenarios**:

1. **Given** it is the app's very first launch, **When** the app initializes, **Then** a 12-word BIP-39 mnemonic and derived Nostr keypair are generated silently in the background with no user interaction, no UI blocking, and no internet connection required, and the mnemonic is persisted to platform secure storage before any UI is shown.
2. **Given** identity creation has completed on first launch, **When** the app proceeds, **Then** a backup reminder notification is created and pinned as the first item in the Notifications screen; this notification persists until the user explicitly confirms backup and cannot be dismissed by swiping or marking as read.
3. **Given** it is the app's first launch, **When** the app opens, **Then** a 6-slide walkthrough is shown covering: welcome, privacy, security, encrypted chat, taking offers, and creating offers.
4. **Given** the user taps "Done" or "Skip" on the walkthrough, **When** the navigation completes, **Then** the node choice is shown: every node of the registry as a node card (the same card as the Settings selector), the default node first, and the full operator disclaimer ("The Mostro development team is not responsible for how node operators use the platform…").
4a. **Given** the walkthrough is on screen, **When** the user reaches the node choice, **Then** each card already shows the node's settings (fee, range, currencies — kind 38385, downloaded first) and its open orders (counted from kind 38383, downloaded after the settings); a figure still missing shows a skeleton, never a spinner.
4b. **Given** the node choice, **When** the user taps a card and then "Use this node", **Then** that node becomes the active node and the user lands on the order book. "Use this node" is disabled until a card is tapped.
4c. **Given** the node choice, **When** the user taps "Skip" without choosing, **Then** the default node (the global Mostro node) is the active node and the user lands on the order book.
5. **Given** the user has previously completed the walkthrough and the node choice, **When** they reopen the app, **Then** they go directly to the order book with no walkthrough. A user who quit on the node choice sees the walkthrough again.
6. **Given** the user has not yet confirmed their backup, **When** they look at the notification bell in the app bar, **Then** a red dot indicator (not a number badge) is visible on the bell icon.
7. **Given** the notification bell has an active red dot or a numbered unread badge, **When** the indicator first appears or the count changes, **Then** the bell icon plays a left-right shake animation (two oscillations, ~300 ms total, easing in and out).
8. **Given** the backup reminder notification is pinned, **When** the user taps it in the Notifications screen, **Then** they are navigated directly to the Account screen.

---

### User Story 2 — Secret Words Backup (Priority: P1)

The user taps the backup reminder or navigates to the Account screen. Until the words are backed up, Account shows an amber "Secure your reputation" banner and no Secret Words card; the banner opens a sheet that starts a 3-step backup: write down the 12 words, tap 3 of them asked at random (4 options each, decoys drawn from the mnemonic; only when the mnemonic has too few distinct words are the missing decoys filled from a fixed word list), done. Passing the verification is what confirms the backup — merely viewing the words is not sufficient. Once confirmed, the backup notification is permanently removed, the red dot on the bell disappears permanently, and Account swaps the banner for the Secret Words card (masked, with a "Backed up" chip), persisted across sessions.

**Why this priority**: Funds recovery depends on these words. Without this flow the user has no way to restore their account after device loss. Asking 3 words back — rather than passive viewing or a checkbox — proves the words were written down.

**Independent Test**: Can be fully tested by navigating to Account, opening the banner's sheet, running the 3 steps and tapping the 3 correct words, then confirming: (a) the backup notification is gone from the Notifications screen, (b) the red dot on the bell is gone, (c) Account shows the masked Secret Words card and no banner, (d) reopening the app shows no backup reminder.

**Acceptance Scenarios**:

1. **Given** the backup is not confirmed, **When** the Account screen loads, **Then** it shows the "Secure your reputation" banner and does not render the Secret Words card.
2. **Given** the banner's sheet, **When** the user taps "I'll do it later", **Then** the sheet closes and the banner stays on Account.
3. **Given** the verification step, **When** fewer than the 3 words are answered correctly, **Then** "Confirm" stays disabled; "View words" returns to the words keeping the answered slots; a second wrong pick on the same word returns to the words and starts a new round.
4. **Given** the 3 words are answered correctly, **When** the user taps "Confirm", **Then** the backup is marked as confirmed in persistent storage, the backup reminder notification is permanently removed from the Notifications screen, and the red dot on the notification bell permanently disappears.
5. **Given** the backup is confirmed, **When** the user navigates to the Account screen, **Then** it shows the Secret Words card fully masked with a "Backed up" chip and no banner; "Show words" reveals all 12 words in order with only "Hide" and "Copy" (no confirmation is asked again), and leaving the screen masks them again.
6. **Given** the user generates a new identity (User Story 15), **When** the new mnemonic is stored, **Then** the backup confirmation is reset: the backup reminder notification is re-pinned, the red dot reappears, and Account shows the banner again.
7. **Given** the user imports an identity from a mnemonic they typed in (User Story 15), **When** the mnemonic is stored, **Then** the backup counts as confirmed: no backup reminder notification is pinned, the bell shows no red dot, and Account shows the Secret Words card — the words came from the user's own backup, so the app MUST NOT ask them to write them down again. A reminder armed earlier (first run, or the replaced identity) is cleared.

---

### User Story 3 — Browse the Order Book (Priority: P1)

A user browses available buy/sell offers in the public order book. The list is organized into two tabs (BUY BTC / SELL BTC) from the taker's perspective. Each order card shows fiat amount, currency, price type (market price with its premium, or fixed sats with the price per BTC they represent, in the order's currency; fixed-sats orders carry no premium, so the premium filter, the best-premium sort and the best-premium highlight leave them out), payment methods, and the maker's reputation stats. The user can filter by currency, payment method, rating range, and premium range.

**Why this priority**: This is the core discovery surface. Users must see and evaluate existing offers before taking or creating one.

**Independent Test**: Fully testable by opening the app and verifying the two-tab order book renders populated order cards with all fields; applying a filter reduces the visible order list.

**Acceptance Scenarios**:

1. **Given** the order book has pending orders, **When** a user opens the app, **Then** the order book shows two tabs (BUY BTC / SELL BTC) with a scrollable list of order cards.
2. **Given** an order card is rendered, **When** a user looks at it, **Then** they can see: fiat amount or range, currency code, country flag, price type, premium, payment methods, and the maker's reputation: rating, ratings count and the month of their first trade (`★ 4.97 · 687 ratings · since Mar 2023`, DS-L10N-5).
3. **Given** the user taps the Filter button, **When** they select a currency or payment method, **Then** only matching orders are shown and the offer count updates.
4. **Given** there are no matching orders for the active filter, **When** the filter is applied, **Then** a "No orders available" empty state is shown.
5. **Given** the user applied filters, **When** they close the app completely and reopen it, **Then** the same filters are still applied and the Filter chip shows that the book is filtered and how many filters are on (#575).
6. **Given** filters are applied, **When** the user taps Reset in the Filters dialog or Clear filters in the empty state, **Then** the book is unfiltered and stays unfiltered after the app is reopened.
7. **Given** the web app open in a phone browser that can install it, not yet installed, **When** the order book has loaded, **Then** a card under the app bar offers to install it (#778): Install opens the browser's own install dialog on Android and the Share → Add to Home Screen steps on iOS, and Not now closes it.
8. **Given** the user answered the install card either way, **When** they reopen the app on the same device, **Then** the card does not show again, even under a new identity.

---

### User Story 4 — Create an Order (Priority: P1)

A user who cannot find a suitable offer creates their own buy or sell order. They specify the fiat amount (or a min–max range), currency, accepted payment methods, and choose between market price (with optional ±10% premium/discount) or a fixed satoshi amount. Once submitted, the order is published and appears in the public order book for others to take.

**Why this priority**: Makers (order creators) are the supply side of the marketplace. Without them there is no liquidity.

**Independent Test**: Fully testable by tapping the FAB (+), selecting Buy or Sell, filling in all required fields, submitting, and verifying the order appears in My Trades and the public order book.

**Acceptance Scenarios**:

1. **Given** a user taps the floating "+" button, **When** they choose Buy or Sell, **Then** they are taken to the Create Order screen with the selected order type pre-filled.
2. **Given** the Create Order form is open, **When** the user fills in fiat amount, currency, and at least one payment method, **Then** the Submit button becomes enabled.
3. **Given** the user selects "Market Price", **When** they adjust the premium slider, **Then** the value updates between -10% and +10%.
4. **Given** the user submits a valid order, **When** submission succeeds, **Then** the order appears in My Trades as "Pending" and is visible in the public order book.
5. **Given** the user tries to submit without any payment method selected, **When** they tap Submit, **Then** a validation error is shown and no order is sent.
6. **Given** the user submits a valid order, **When** the Mostro node does not respond within the timeout, **Then** a "no response" message is shown and no order is created (it does not appear in My Trades or the order book).

---

### User Story 5 — Take an Existing Order (Priority: P1)

A user finds an offer in the order book and taps it to view the full order details: fiat amount, currency, payment methods, creation date, order UUID, and the maker's reputation. They tap Buy or Sell to take the order. For range orders, they first specify the exact fiat amount within the allowed range. The app submits the take action and transitions to the trade execution flow.

**Why this priority**: Taking an order is the primary path users use to enter a trade. It is the most common user action.

**Independent Test**: Fully testable by tapping an order card, reviewing details, tapping the action button, and verifying the trade appears in My Trades with the appropriate waiting state.

**Acceptance Scenarios**:

1. **Given** a user taps an order card, **When** the Take Order screen opens, **Then** it shows: fiat amount, currency, flag, payment methods, creation date, order ID (copyable), maker reputation stats, and a countdown to expiry.
2. **Given** the order is a range order, **When** the user taps the action button, **Then** a modal appears asking them to enter a specific fiat amount within the min–max bounds.
3. **Given** the user enters a valid amount and confirms, **When** the take action succeeds, **Then** the trade appears in My Trades and the user is navigated to the next step appropriate to their role.
4. **Given** the order has already been taken by another user, **When** this user submits, **Then** an error is shown and the user returns to the order book.

---

### User Story 6 — Trade Execution: Buyer Flow (Priority: P1)

A buyer (taker of a sell order) completes a trade. Without NWC, they manually enter a Lightning invoice or Lightning address so the platform knows where to send the sats. With NWC, this step is automatic. Once the seller pays the hold invoice, the trade goes active. The buyer contacts the seller, sends fiat, then taps "Fiat Sent". The seller verifies and releases the sats, completing the trade.

**Why this priority**: End-to-end trade completion is the core value of the app.

**Independent Test**: Fully testable by completing a full buy trade in both NWC and manual modes, verifying each step transitions correctly.

**Acceptance Scenarios**:

1. **Given** a buyer has taken a sell order and NWC is NOT configured, **When** the app prompts for a Lightning invoice, **Then** the buyer sees an input screen with the sats and fiat amounts, and can enter an invoice or Lightning address.
2. **Given** a buyer has taken a sell order and NWC IS configured, **When** the order is accepted, **Then** the invoice step is skipped entirely and the buyer proceeds to the active trade view.
3. **Given** the trade is in "active" status, **When** the buyer views Trade Detail, **Then** they see: trade summary, payment method, order ID, instructions to contact the seller, a "Fiat Sent" primary CTA, a secondary row with outlined Cancel and Dispute buttons, and a persistent chat chip for Contact.
4. **Given** the buyer has sent fiat payment, **When** they tap "Fiat Sent", **Then** the order status changes to "Fiat sent" and the seller sees instructions to verify and release.
4a. **Given** an active trade in a stablecoin (a catalogue entry with a `peg`, app#884), **When** the buyer views Trade Detail, **Then** the step tells them to send on the network the payment method names, to the address the seller shared in the chat, and then to paste the transaction ID in the chat, their proof of the transfer in a dispute. The seller is asked for their address on that network, and once the payment is marked as sent, to check by that ID that it arrived before releasing. Every step of the buyer's leg calls it the payment, never fiat, for a fiat trade too.
5. **Given** the seller releases sats, **When** the daemon settles the hold invoice, **Then** the seller is prompted to rate the buyer right away, on the last of their five timeline steps; the buyer sees the payout as pending and is prompted to rate the seller once the Lightning payment completes (#586). The buyer's timeline has six steps: while the payout is pending the release is done and "Mostro sends you your sats" is current, and it is done at `success`, when rating opens (#844).

---

### User Story 7 — Trade Execution: Seller Flow (Priority: P1)

A seller (taker of a buy order) completes a trade. They must pay a hold Lightning invoice generated by the platform — either automatically via NWC or manually via QR code. While the hold invoice is held by the platform, the trade goes active. The seller waits for the buyer to send fiat and confirm. After verifying receipt, the seller taps "Release" and confirms, sending the sats to the buyer and completing the trade.

**Why this priority**: Sellers are the counterparty to every buyer. Both flows must work for trades to complete.

**Independent Test**: Fully testable by running a complete sell-side flow, verifying the QR screen (no NWC), the NWC auto-pay screen, and the release confirmation modal all work end-to-end.

**Acceptance Scenarios**:

1. **Given** a seller takes a buy order and NWC is NOT configured, **When** the hold invoice is ready, **Then** the seller sees a QR code with the invoice amount, a Copy button, a Share button, and a "Pay with Lightning wallet" button that launches the bolt11 into an external wallet via the `lightning:<bolt11>` URI scheme.
1a. **Given** no app on the device can handle the `lightning:` URI, **When** the seller taps "Pay with Lightning wallet", **Then** the app MUST surface a SnackBar explaining that no Lightning wallet was found, leaving the QR, Copy, and Share options still usable.
2. **Given** a seller takes a buy order and NWC IS configured, **When** the hold invoice is ready, **Then** a simplified screen appears with a "Pay with Wallet" button that auto-pays via the connected wallet. If NWC payment fails, the screen falls back to the QR view of scenario 1.
2a. **Given** the seller has paid the hold invoice (QR or NWC path), **When** mostrod confirms the HTLC and broadcasts the order update as Active, **Then** the app MUST auto-navigate from the pay-invoice screen to Trade Detail without any further user action; the navigation is driven by the live order status stream, not by the local wallet success callback.
2b. **Given** the seller is still on the pay-invoice screen, **When** mostrod broadcasts a terminal cancellation (canceled / cooperativelyCanceled / canceledByAdmin / expired), **Then** the app MUST leave the pay-invoice screen and surface a cancellation notice so the user is not stranded on a dead invoice.
3. **Given** the trade is active, **When** the seller views Trade Detail, **Then** they see instructions to contact the buyer with payment details, a disabled "waiting for the buyer" primary state, a secondary row with outlined Cancel and Dispute buttons, and a persistent chat chip for Contact.
4. **Given** the buyer confirms "Fiat Sent", **When** the seller views Trade Detail, **Then** the status changes to "Fiat Sent" and a "Release" button becomes available.
5. **Given** the seller taps "Release", **When** the confirmation modal appears, **Then** tapping "Yes" releases the sats and transitions to the success/rating screen.
6. **Given** the seller confirmed the release, **When** the daemon has not yet settled the hold invoice (it can take tens of seconds), **Then** Release shows as "Releasing… waiting for the node" and cannot be pressed again; the wait ends when the order moves, and after 90 s without a move Release is offered again with a notice (a retry is safe: a daemon that already released refuses it).

---

### User Story 8 — Encrypted P2P Chat (Priority: P1)

During an active trade, both parties communicate privately via an end-to-end encrypted in-app chat. Messages are visible only to the two trade participants. Users can also send encrypted image and file attachments. The chat room shows the peer's avatar, handle, a Trade Information panel, and a User Information panel with the peer's alias, avatar and public reputation. The shared encryption key is never shown: a user in a dispute can have it sent to the solver (#415).

**Why this priority**: Communication is critical for coordinating fiat payment delivery — trades cannot realistically complete without it.

**Independent Test**: Fully testable by opening a chat room during an active trade, sending text and an image from both sides, and verifying messages appear on both devices and persist after app restart.

**Acceptance Scenarios**:

1. **Given** a trade is active, **When** a user taps "Contact", **Then** they are taken to the chat room showing the peer's avatar, handle, and any existing message history.
2. **Given** the chat room is open, **When** the user taps "Exchange Information", **Then** a panel shows the order ID, sats and fiat amounts, trade status (the same status as the trade header above the chat), payment method, and creation date. A figure the trade does not carry yet (sats before a market price resolves, a missing payment method) is left out, never shown as a placeholder.
3. **Given** the chat room is open, **When** the user taps "User Information", **Then** a panel shows the peer's alias and avatar for this order (the same as the chat header) and their public reputation: the taker's snapshot the daemon sends a maker, or for a taker the maker's rating tag on the order. When neither is known (a full-privacy taker), the panel says the reputation is not available. No key is shown.
4. **Given** the user sends a message, **When** it is submitted, **Then** it appears immediately in the conversation (before relay confirmation) and is end-to-end encrypted.
5. **Given** the user attaches an image or file, **When** it is sent, **Then** it uploads encrypted and the recipient can view or download it securely.
6. **Given** there are unread messages, **When** the user has not opened the chat, **Then** a red dot appears on the Chat tab in the bottom nav and on the specific chat list item.

---

### User Story 9 — Dispute System with Admin Chat (Priority: P2)

Either party can open a dispute during an active trade if they cannot resolve a disagreement. The platform assigns an admin (dispute resolver) who communicates with the user via a separate encrypted admin chat. Once a solver takes the dispute, the user can optionally send them the P2P chat key from the dispute chat (a key button in its app bar, behind a confirmation, and again as often as they want, #415), so the solver can read the trade conversation — that one only. The admin can release sats to the buyer or cancel the order and refund the seller. The seller can also voluntarily release at any point during a dispute.

**Why this priority**: Disputes are the safety net that enables users to trust the platform. Without it, fraud cannot be addressed.

**Independent Test**: Fully testable by initiating a dispute on an active trade, verifying the dispute card appears in the Disputes tab, and simulating admin assignment, chat, and both resolution outcomes.

**Acceptance Scenarios**:

1. **Given** a trade is active or in "fiat-sent" status, **When** a user taps "Dispute" and confirms, **Then** the trade status changes to "Dispute" and a dispute card appears in the Disputes tab.
2. **Given** an admin is assigned, **When** the user views the Disputes tab, **Then** the dispute status shows "In progress" and the dispute chat is accessible.
3. **Given** the dispute chat is open and the admin has not yet sent a message, **When** the user views the screen, **Then** an informational card explains that the mediator will join shortly.
4. **Given** the dispute chat is active (admin assigned), **When** the user sends messages, **Then** the admin receives them and can respond.
5. **Given** the admin resolves in the buyer's favor, **When** resolution is processed, **Then** the chat becomes read-only with a lock message and the order completes as success.
6. **Given** the admin resolves in the seller's favor, **When** resolution is processed, **Then** the hold invoice is canceled, and the chat shows "The administrator canceled the order and refunded you."
7. **Given** the seller taps "Release" during a dispute, **When** confirmed, **Then** the dispute closes and the order transitions to success without admin involvement.
8. **Given** the user opens the dispute chat, **When** it renders, **Then** it opens with v1's information card, in v1's wording, which scrolls with the messages: "Dispute with [role]: [handle]" with the dispute's status chip, the full order ID and dispute ID on labelled lines in monospace (wrapped, never shortened, tap to copy), and, while the dispute is open, the status sentence for its status and three instructions. Once the dispute is resolved the card shows neither: the resolved outcome ends the conversation, after the last message, where the chat opens (#800). The card never points to the chat's shared key (#415, #680).
9. **Given** a trade is in dispute, **When** either party views Trade Detail, **Then** both see "View dispute" and a Cancel button (the seller also sees Release). Cancel is the cooperative cancel mostrod accepts in `dispute` as in `active`: the first party's asks, the other's accepts, ending the trade and closing the dispute as cooperatively canceled. A cancel request made before the dispute opened stays open through it, so its notice stays, the requester gets no second Cancel and the counterparty's reads "Accept cancel".

---

### User Story 10 — Post-Trade Rating (Priority: P2)

After a trade completes, both parties are prompted to rate each other on a 1–5 star scale. Rating is optional — users can close the prompt without consequence. Ratings accumulate into each user's public reputation, which is displayed on their order cards in the order book (average rating, total reviews, days active).

**Why this priority**: Reputation is the trust mechanism that allows users to confidently trade with strangers.

**Independent Test**: Fully testable by completing a trade, submitting a 4-star rating from both sides, and verifying the counterparty's reputation score updates on their order cards in the order book.

**Acceptance Scenarios**:

1. **Given** a seller releases sats, **When** the hold invoice settles (`settled-hold-invoice`), **Then** the seller is prompted to rate the buyer via a Rate button on the trade screen — without waiting for the payout to the buyer, which is Mostro's job and may take long if it retries. mostrod sends the seller `rate` with the release and accepts the seller's rating in that status (#586).
2. **Given** a buyer receives the Lightning payment, **When** the order reaches "success", **Then** the buyer is prompted to rate the seller.
3. **Given** the user taps "Rate", **When** the rating screen opens, **Then** 5 tappable stars are shown and the Submit button is disabled until at least 1 star is selected.
4. **Given** the user selects 4 stars and taps Submit, **When** the rating is sent, **Then** the screen closes and the trade moves to a completed state.
5. **Given** the user taps "Close" instead of rating, **When** they dismiss the prompt, **Then** they return to the order book without penalty.

---

### User Story 11 — NWC Wallet Integration (Priority: P2)

A user connects a Lightning wallet via Nostr Wallet Connect by pasting a connection URI or scanning a QR code in Settings. When connected, the wallet name, connection status, and balance are shown. With NWC active, buyers skip manual invoice entry and sellers skip manual invoice payment — everything is automatic. If auto-payment fails, a manual fallback is presented.

**Why this priority**: NWC significantly reduces trade friction and is the preferred payment path for power users.

**Independent Test**: Fully testable by connecting a real NWC-compatible wallet, running a buy trade and a sell trade, and verifying both the invoice generation and payment steps are skipped.

**Acceptance Scenarios**:

1. **Given** NWC is not configured, **When** the user taps the Wallet card in Settings, **Then** a connection screen appears with a text field for the NWC URI and a QR scan option.
2. **Given** a valid NWC URI is entered, **When** the user taps Connect, **Then** the wallet connects and the Settings card shows "Connected. Balance: X sats".
3. **Given** NWC is connected and a buyer takes a sell order, **When** Mostro requests an invoice, **Then** the app auto-generates and submits the invoice without showing the manual Add Invoice screen.
4. **Given** NWC is connected and a seller takes a buy order, **When** a hold invoice arrives, **Then** a simplified screen with "Pay with Wallet" appears instead of the QR code screen.
5. **Given** NWC auto-payment fails, **When** the error occurs, **Then** the manual payment fallback is shown.

---

### User Story 12 — My Trades List (Priority: P1)

A user views all their active and historical trades in the My Trades tab. Each card shows the action (buying/selling), current status badge, their role (created by / taken by), fiat amount, currency, payment method, and relative time. Trades are filterable by status. Tapping a card opens Trade Detail. A badge on the tab signals unseen trade updates.

**Why this priority**: Users need real-time visibility into the state of their active trades, especially during time-sensitive steps.

**Independent Test**: Fully testable by creating a trade, navigating to My Trades, verifying the card appears with correct details, and applying a status filter.

**Acceptance Scenarios**:

1. **Given** the user has at least one trade, **When** they open the My Trades tab, **Then** a list of trade cards is shown with status badge, role badge, fiat amount, currency, payment method, and timestamp.
2. **Given** the user applies a status filter, **When** a status is selected from the dropdown, **Then** only trades with that status are shown.
3. **Given** a trade has a status update the user has not yet seen, **When** they look at the bottom nav bar, **Then** a red dot badge appears on the My Trades tab.
4. **Given** the user taps a trade card, **When** they navigate, **Then** the Trade Detail screen for that specific trade opens.
5. **Given** the user has trades on more than one Mostro node, **When** they open My Trades or the Chats list, **Then** only the active node's trades and their conversations are shown, and the needs-action and unread counts count only those; switching node shows the new node's (#813). A trade whose row does not know its node is shown on no node until its node names it — in a restore, or in a message about it — which gives it that node; a finished one that nothing names is removed, with its conversation, 72 hours after the app first ran with this rule; a live one stays hidden (FR-058c).

---

### User Story 13 — Notifications Center (Priority: P2)

The user receives in-app notifications for all trade lifecycle events: order taken, payment required, invoice waiting, fiat confirmed, payment settled, rating requested, etc. The notification bell shows a numbered badge for unread items. Tapping a notification navigates to the relevant screen. The Notifications screen is one list with no filter tabs: a trade's notifications share one card, and the trades whose next step is the user's are pinned above the rest. Users can swipe a card away, mark all as read, or clear all (#610).

**Why this priority**: Notifications keep users informed during asynchronous trade steps without requiring them to actively poll.

**Independent Test**: Fully testable by completing a trade and verifying each event generates a notification, the badge counts correctly, and tapping each notification navigates appropriately.

**Acceptance Scenarios**:

1. **Given** a trade event occurs, **When** the app receives it, **Then** it appears in the Notifications screen in its trade's card, with an icon, its whole title, its message and a timestamp. The icon and colour say what the event means to the user: their step, a wait, chat, dispute, or finished. Whose step it is follows the user's side of the trade, so `active` is the buyer's step and the seller's wait. Earlier events of the same trade expand below it as a one-line timeline.
2. **Given** there are unread notifications, **When** the user looks at the app bar, **Then** the bell shows a numbered badge (pill shape, dark gold) with the unread count and animates.
3. **Given** the user taps a notification, **When** they navigate to the relevant screen, **Then** the notification is marked as read and its indicator disappears. The only exception is the resolver's chat card: it opens the trade, and only the dispute chat marks it read (#610).
3a. **Given** a trade has unread notifications, **When** the user taps "Go to trade" on its card, or opens that trade's detail screen from anywhere, **Then** every notification of that trade is marked read except its chat cards. Seeing the trade is not reading its messages: the chat screens own those cards and mark them read when opened (#610).
4. **Given** the user opens the overflow menu in Notifications, **When** they tap "Mark all as read", **Then** all notifications are marked read and the badge disappears.
5. **Given** the user opens Notifications, **When** the list renders, **Then** there are no filter tabs. Trade cards and notifications that belong to no trade share one list, newest first, and a dispute stays in its trade's card, marked in red.
6. **Given** a trade's next step is the user's, as My Trades decides it from the trade's **current** state, **When** the list renders, **Then** that trade's card sits under a "Needs your action" header above a "Recent" header, and it carries the step (e.g. "Add invoice", "Release sats"). An old notification about a step already taken never pins its trade. With no such trade, neither header is shown.
7. **Given** a trade card, **When** it renders, **Then** its header names the trade: the user's side, the fiat amount and currency, the sats when fixed, and the payment method with the short order id. When the trade row is gone, the header is the short order id.
7a. **Given** a trade card whose trade row is gone — a maker's order canceled before anyone took it loses its row — **When** the trades have loaded, **Then** the card offers no "Go to trade": there is no trade left to open, and a card with no earlier events then has no footer. While the trades load, or if they fail, the link stays: no answer is not an absent row.
8. **Given** a card in Notifications, **When** the user swipes it away, **Then** it disappears at once and a snack bar offers Undo. A trade card deletes all its notifications. They are deleted only once the snack bar closes without Undo; Undo brings the card back and deletes nothing. There is no per-notification menu.

---

### User Story 14 — Settings & Preferences (Priority: P2)

Users configure app preferences from the Settings screen: language, default fiat currency, default Lightning address (pre-filled in invoice inputs), NWC wallet connection, relay list with on/off toggles, push notification preferences, Mostro node selection, and access to debug logs.

The app always has all three payment methods: Lightning, NWC and the Cashu wallet. Lightning (invoices and Lightning address) works as it always has, and the NWC wallet and the Cashu wallet stay reachable from Settings whatever Mostro node is active and whichever escrow backend it runs. The active node's escrow mode decides only how a trade on that node settles; it never hides, disables or removes a payment method from the app.

**Why this priority**: Default currency and language settings directly affect usability in each user's local market.

**Independent Test**: Fully testable by changing the default fiat currency to MXN and verifying it is pre-selected on the next Create Order.

**Acceptance Scenarios**:

1. **Given** the user opens Settings, **When** they view the screen, **Then** these configuration entries are shown: Language, Default Fiat Currency, Lightning Address, NWC Wallet, Cashu Wallet, Relays, Push Notifications, Log Report, and Mostro Node.
2. **Given** the user taps Default Fiat Currency, **When** the currency dialog opens, **Then** they can search by name or code, and selecting one saves it as the default.
3. **Given** the user has a Lightning address saved, **When** they start a buy trade, **Then** the invoice input is pre-filled with the saved address.
4. **Given** the user manages relays, **When** they toggle a relay off, **Then** the app stops connecting to that relay.
5. **Given** any active Mostro node, Lightning or Cashu, **When** the user opens Settings, **Then** the Lightning address, the NWC wallet and the Cashu wallet are all shown and all open. Switching to a node with the other escrow backend shows the same three.
6. **Given** the web app in a browser that can install it, not yet installed, **When** the user opens Settings, **Then** the App group lists Install app, which installs it as the order book's card does (FR-018a), whether or not that card was answered. Native builds and the installed web app do not list it.

---

### User Story 15 — Account & Identity Management (Priority: P2)

Users manage their cryptographic identity from the Account screen: view their 12 secret recovery words, toggle between Reputation mode (public trade history) and Full Privacy mode (anonymous), and optionally generate a fresh identity.

**Why this priority**: Privacy mode is a core differentiator — users trading in sensitive jurisdictions need full anonymity.

**Independent Test**: Fully testable by toggling privacy mode and verifying the identity used in subsequent trades changes accordingly.

**Acceptance Scenarios**:

1. **Given** the user opens Account, **When** the screen loads, **Then** they see the masked mnemonic, a privacy mode toggle, and a "Generate New User" option.
2. **Given** the user is in Reputation mode, **When** they switch to Full Privacy mode, **Then** a new identity is used for trades and no reputation data is accumulated.
3. **Given** the user generates a new identity, **When** confirmed, **Then** a new 12-word mnemonic is created and the backup reminder reactivates.
4. **Given** the user imports an identity from a mnemonic, **When** the import succeeds, **Then** the backup reminder does not activate and is cleared if it was already active.

---

### Edge Cases

- What happens when the user's order expires before anyone takes it? → The order is removed from the public order book and a cancellation notification is shown.
- How does the system handle Lightning payment failures? → Status transitions to "payment-failed"; the buyer is prompted to re-enter a new invoice manually (auto-submit via NWC is disabled for retries).
- What happens if the seller does not respond after a take attempt? → A session timeout fires, returns the user to the order book with a timeout notification.
- What happens if the Mostro node does not respond when creating an order? → A timeout fires; the order is treated as not created (nothing is shown in My Trades or the order book) and a "no response, try again later" message is shown.
- What happens if a dispute is opened but no admin is available? → The dispute shows "Initiated" status; the user waits in the Disputes tab until an admin picks up the case.
- What happens when a user tries to submit a 0-star rating? → The Submit button remains disabled; at least 1 star must be selected.
- What happens when a cooperative cancel is pending agreement from the other party? → Both sides are told, from the daemon's `cooperative-cancel-initiated-by-{you,peer}`: a Notifications card each, and a notice on the trade screen. The requester's screen drops the Cancel action (the trade stays open; Dispute and the step's primary action stay). The counterparty's Cancel reads "Accept cancel", and its confirmation dialog says the cancel ends the trade for both. The chat card is the Contact button.
- What happens if the shared key for dispute chat is not yet established? → The dispute chat input is hidden; the system retries key establishment automatically and shows it once available.

---

## Requirements *(mandatory)*

### Functional Requirements

**Onboarding & Identity**

- **FR-001**: The system MUST generate a 12-word BIP-39 mnemonic and derive a Nostr keypair automatically on first launch, with no user input, no registration, and no internet connection required. Generation MUST complete before any trade-related UI is accessible.
- **FR-002**: The generated mnemonic MUST be persisted to platform secure storage (iOS Keychain / Android Keystore) immediately after generation, before any UI transition occurs.
- **FR-002a**: If secure storage persistence fails during first launch, the system MUST: (a) halt onboarding and display a blocking error message instructing the user to check device settings and restart the app; (b) NOT proceed to the walkthrough or any other UI; (c) NOT proceed to the order book in any state where the mnemonic is not durably persisted. Recovery path: the user restarts the app and the system retries persistence on the next launch.
- **FR-003**: The system MUST display a 6-page illustrated walkthrough on first launch only; it MUST NOT appear on subsequent launches.
- **FR-003a**: After the walkthrough the system MUST ask which Mostro node to trade on, listing the registry's nodes with the default node first and the operator disclaimer in full. Skipping MUST keep the default node. The first run is complete — and the walkthrough no longer shown — only once a node is chosen or the choice skipped. Installs that completed the first run before this step existed MUST NOT be asked.
- **FR-003b**: The walkthrough's first slide MUST offer "I already use Mostro: import my words", leading to the import screen (`/migrate`, also the address the old web origin sends a moving user to, #958). There the 12 words go through the same validation and identity replacement as Account's import; the identity created at startup holds nothing yet, so no warning is shown. On success the restore of FR-058b runs on the active node, the backup counts as confirmed (User Story 15, scenario 7), and the first run completes on Book without the node choice. Someone new goes back to the walkthrough. Once the first run is complete, `/migrate` opens Account with its import dialog, behind Account's warning about what the current identity still holds.
- **FR-003b**: The node choice's data MUST be requested while the walkthrough is shown, in two passes: every node's kind 38385 event (after the relays are connected), then the nodes' open orders. The second pass MUST NOT start before the first has settled.
- **FR-004**: Upon successful identity generation on first launch, the system MUST create a backup reminder notification and pin it as the first item in the Notifications screen. This notification MUST NOT be dismissible by swipe-to-dismiss or "Mark all as read" — it can only be removed by the user confirming their backup through the 3-step backup's word verification, or by an identity import (FR-013a), which pins no such notification in the first place.
- **FR-005**: The notification bell icon in the app bar MUST display a red dot indicator (no number) whenever the backup has not yet been confirmed by the user. Once backup is confirmed, the red dot MUST disappear permanently and MUST NOT reappear unless a new identity is generated.
- **FR-006**: The notification bell MUST display a numbered badge (pill shape, dark gold) showing the count of unread non-backup notifications once the backup is confirmed. The red dot and the numbered badge are mutually exclusive: the red dot takes priority while backup is pending.
- **FR-007**: The notification bell MUST play a left-right shake animation (two oscillations, approximately 300 ms, ease-in-out) whenever any indicator becomes active (red dot appears, or unread badge count increases). The animation MUST NOT loop continuously — it fires once per state change.
- **FR-008**: Tapping the backup reminder notification MUST navigate the user directly to the Account screen.
- **FR-009**: The Account screen MUST render exactly one of: the "Secure your reputation" banner while the backup is unconfirmed, or the Secret Words card once it is confirmed. The card MUST display the mnemonic fully masked by default; none of the words are visible until the user taps "Show words", and they MUST be masked again when the screen is left. The Account screen does not show the user's public key.
- **FR-010**: When the user taps "Show words" on the Secret Words card, the system MUST reveal all 12 mnemonic words in order and offer only "Hide" and "Copy" — no confirmation checkbox.
- **FR-011**: For a generated mnemonic, the backup MUST only be marked as confirmed when the user answers correctly the 3 words the backup flow asks at random. Viewing the words MUST NOT confirm the backup. An imported mnemonic is the one exception (FR-013a).
- **FR-012**: When the verification is confirmed, the system MUST: (a) persist the confirmed state to local storage, (b) permanently remove the backup reminder notification from the Notifications screen, and (c) permanently remove the red dot from the notification bell. These changes MUST survive app restart.
- **FR-013**: If the user generates a new identity (via Account screen), the backup confirmation state MUST be reset to unconfirmed, re-triggering the backup reminder notification and the red dot on the bell.
- **FR-013a**: If the user imports an identity from a mnemonic (via Account screen), the backup confirmation state MUST be set to confirmed instead: no backup reminder notification is pinned, no red dot appears, and any reminder already armed MUST be cleared. An imported mnemonic is one the user already holds, so the app MUST NOT ask for it to be backed up or verified. This is an explicit exception to FR-004 and FR-011. This MUST survive app restart.

**Order Book**

- **FR-014**: The system MUST display a public order book with two tabs (BUY BTC / SELL BTC) labeled from the taker's perspective.
- **FR-015**: Each order card MUST display: fiat amount or range, currency code, country flag, price type, premium, payment methods, and the maker's reputation: average rating, ratings count and the month of their first trade, in the one format every screen uses (`.specify/DESIGN_SYSTEM.md` DS-L10N-5).
- **FR-016**: The order book MUST support filtering by fiat currency (multi-select), payment method (multi-select), rating range (slider), and premium range (slider).
- **FR-016a**: The order-book filters MUST persist across app restarts, as a device preference (a new identity keeps them). A stored value MUST be validated on load — ranges clamped to the slider bounds, an unreadable control reset to "no filter" on its own — and every selected value MUST stay visible in the Filters dialog even when the currency catalogue or the method list no longer offers it, so it can be deselected. While any filter is on, the Filter chip MUST say so and how many are on (#575).
- **FR-017**: The system MUST display only orders with "pending" status in the public order book.
- **FR-018**: Orders in the public order book MUST be sorted by ascending expiration time (soonest expiring first).
- **FR-018a**: On the web build, the order book MUST offer to install the app once per device (#778), with a card under the app bar shown only when all hold: the browser runs on a phone or tablet (Android or iOS); the page is not already the installed app (`display-mode: standalone`, or `navigator.standalone` on iOS); the browser can install it (Android: it fired `beforeinstallprompt`, which the page keeps and whose own mini-infobar it suppresses; iOS: always, as instructions, since Safari has no install API); the book has loaded; and the user has not answered the card. Install MUST ask for the browser's dialog within the tap, before anything is awaited, since browsers refuse it once the user activation is gone. Install and Not now are both the answer: it MUST be stored as a device preference (`pwaInstallAnswered`; a new identity keeps it), and an ignored card shows again on the next visit. The card MUST show in portrait only: in landscape or a wider-than-tall window the order book's fixed header already fills most of the height, so it waits, and not shown is not answered. It MUST never take more than a third of the screen's height; on a short screen its text scrolls inside it and its answers stay in view. Settings keeps the install available (User Story 14, scenario 6).

**Order Creation**

- **FR-019**: Users MUST be able to create both buy and sell orders from the floating action button on the home screen.
- **FR-020**: The create order form MUST require: fiat amount (or min/max range), fiat currency, at least one payment method, and price type (market or fixed).
- **FR-021**: Market price orders MUST support a premium/discount slider ranging from -10% to +10%.
- **FR-022**: Users MUST be able to add custom free-text payment methods in addition to selecting from the predefined list.
- **FR-023**: The Submit button MUST remain disabled until all required fields are valid.

**Taking an Order**

- **FR-024**: Tapping an order card MUST navigate to a Take Order detail screen showing all order parameters and maker reputation.
- **FR-025**: For range orders, the system MUST show a modal prompting the taker to enter a specific fiat amount within the order's min–max bounds before confirming.
- **FR-026**: The Take Order screen MUST display a countdown timer showing time remaining until the order expires.

**Trade Execution**

- **FR-027**: When a buyer takes a sell order and NWC is NOT configured, the system MUST prompt them to manually enter a Lightning invoice or Lightning address.
- **FR-028**: When NWC is configured, the system MUST automatically generate and submit a Lightning invoice on the buyer's behalf, bypassing the manual entry screen.
- **FR-029**: When a seller takes a buy order and NWC is NOT configured, the system MUST display the hold invoice as a QR code with Copy, Share, and "Pay with Lightning wallet" actions. The "Pay with Lightning wallet" action MUST launch the bolt11 via the `lightning:<bolt11>` URI (using `url_launcher` with `LaunchMode.externalApplication`), and MUST surface a "no Lightning wallet found" SnackBar if no handler is available. Android builds MUST declare a `<queries>` intent for the `lightning` scheme so the launcher can resolve it on Android 11+. The QR, like the anti-abuse bond's, MUST show the face of the order's node in its centre: its kind 0 picture, or its initial as the node selector shows it, and the active node's when the order does not know its node. A user who trades on more than one node can then tell which one they pay (#851). The code MUST still scan with the centre cleared: it is encoded at error-correction level Q, with the invoice upper-cased in alphanumeric mode, as BIP-173 allows for QR codes.
- **FR-030**: When NWC is configured for a seller, the system MUST present a "Pay with Wallet" button that auto-pays the hold invoice. On NWC failure, the system MUST fall back to the manual QR flow defined in FR-029.
- **FR-030a**: The pay-invoice screen MUST subscribe to the live order-status stream (`tradeStatusProvider`) and auto-navigate to Trade Detail on `Active` (or any later non-cancel status) regardless of the local wallet's success callback. This guarantees that the navigation is driven by mostrod's confirmation of the HTLC, not by the seller's wallet reporting a local send, so both QR and NWC paths converge on the same source of truth.
- **FR-030b**: While the seller remains on the pay-invoice screen, terminal cancellation statuses (`canceled`, `cooperativelyCanceled`, `canceledByAdmin`, `expired`) MUST trigger navigation away from the dead invoice with a user-visible cancellation notice.
- **FR-031**: The Trade Detail screen MUST display a role-appropriate primary CTA button, plus a secondary row of outlined destructive-style buttons (Cancel, Dispute, and — while disputed — Release) below it, based on the current order status and the user's role (buyer or seller). Contact is provided separately via a persistent chat chip, not a dedicated button.
- **FR-031a**: The Trade Detail screen MUST read the user's role from the trade row. When the database answers that there is no row and the order book holds the user's own order, the role MUST be the order's maker side — its maker buys a buy order and sells a sell order — so the screen shows the order's state instead of loading for good. That is the case of a maker's order canceled before anyone took it: Rust wipes its row (`wipe_never_active_trade`) while the book keeps the order, with its `canceled`. The role is never guessed while the lookup is unresolved, nor for an order that is not the user's.
- **FR-032**: The buyer MUST have a "Fiat Sent" primary CTA button available when the trade is in "active" status.
- **FR-033**: The seller MUST have a "Release" primary CTA button available when the trade is in "fiat-sent" status, and again as a secondary-row button while the trade is disputed; tapping it MUST show a confirmation modal before executing.
- **FR-034**: Both parties MUST have "Cancel" (cooperative) and "Dispute" actions available during active trades, presented as outlined destructive-style buttons in the secondary row below the primary CTA.

**P2P Chat**

- **FR-035**: Each active trade MUST have a dedicated encrypted chat room accessible from the Trade Detail screen via the Contact button.
- **FR-036**: The chat MUST support text messages, encrypted image attachments, and encrypted file attachments, **interoperable with v1** in both directions (#589):
  - **Sent**: JPEG, PNG and PDF, recognised by their content (never by name or claimed MIME), up to 25 MB. Images are re-encoded before upload, with the orientation applied to the pixels, so EXIF/GPS metadata never leaves the device.
  - **Received**: everything v1 sends (`image_encrypted`, and `file_encrypted` with `file_type` image, video or document).
  - **Encryption**: ChaCha20-Poly1305 under the raw ECDH secret with the counterpart — the peer's trade key in the P2P chat, the solver in the dispute chat — the key v1 uses. Files are uploaded to Blossom (BUD-02 `/upload`), each upload signed by a throwaway key, never the identity.
  - **Download**: verified against the blob hash in its URL before decrypting.
  - **Storage**: the device caches the encrypted blob only, in an identity-scoped, size-bounded cache; decrypted content stays in memory.
  - **Solver access**: a solver given `K_conv` reads the P2P chat but cannot open its files, as in v1. Changing that needs a protocol change adopted by both clients.
  - **Sending (UI)**: the paperclip offers Photo, Camera (where the device has one) and PDF. A file over 25 MB is refused before it is read, and every file is confirmed (name and size) before it is sent. The upload shows as the sender's own bubble with its progress; a failed one says why and offers Retry (when retrying can succeed) and Discard. An upload cannot be cancelled once started. The web build offers Photo and PDF (no camera) since #589 phase 4.
  - **Viewing (UI)**: a received image is downloaded and decrypted on arrival, as in v1, and drawn at the shape the sender declared; tapping it opens a full-screen viewer with pinch-zoom and Save. Any other file shows a card (name, size, type) and is downloaded only when the user taps Save. Save goes through the system save dialog, where the user chooses; on the web, where there is none, the browser downloads the file.
  - **Dispute chat (UI)**: the same paperclip, bubbles, viewer and hand-off, keyed to the solver (`send_dispute_file`); the attach sheet says only the solver can open the file. The composer shows only once a solver has taken the dispute (#589 phase 3).
  - **Handing off (UI)**: a file of a type v1 sends (JPEG, PNG, PDF, DOC, DOCX, MP4, MOV, AVI — judged by the type Rust reports, not the name; a file declared JPEG, PNG or PDF whose bytes are not is reported as `application/octet-stream`) can also be opened in another app ("Open with…", the default tap on a file card) and shared; any other type can only be saved. Both write a temporary copy, under the app's cache, named from a safe character set with the extension of its type; a copy no app took is deleted at once, one handed off expires after 5 minutes; all are swept at start-up and on an identity change, and those past the 5 minutes when the user returns to the app. These copies and Save are the only ways decrypted content reaches disk.
- **FR-037**: The chat room MUST display the peer's avatar, handle, and provide access to a Trade Information panel and a User Information panel.
- **FR-038**: The User Information panel MUST display the peer's alias, avatar and public reputation, and MUST NOT display the peer's trade public key or the shared ECDH key. The shared key reaches a dispute solver only from Rust (#415).
- **FR-039**: Messages MUST appear optimistically immediately after send, before relay confirmation.
- **FR-040**: The Chat tab in the bottom navigation MUST show a red dot badge when there are unread messages in any chat room.

**Dispute System**

- **FR-041**: Users MUST be able to open a dispute from the Trade Detail screen when the trade is in "active" or "fiat-sent" status.
- **FR-042**: All disputes MUST appear in a dedicated "Disputes" sub-tab within the Chat screen.
- **FR-043**: Each dispute MUST have a separate encrypted chat room for communication between the user and the assigned admin. It shows only the dispute channel's messages (never the peer's), text and attachments; the user can write once a solver has taken the dispute, and its status (solver assigned, resolution) updates live (#143).
- **FR-044**: The dispute chat input MUST be hidden once the dispute is resolved or closed; the chat becomes read-only with a visible lock message.
- **FR-045**: The seller MUST be able to voluntarily release sats from the Trade Detail screen even while a dispute is active.
- **FR-046**: The system MUST display the dispute resolution outcome clearly (admin released sats vs. admin refunded seller).

**Rating**

- **FR-047**: Both parties MUST be prompted to rate each other after a trade completes: the seller when sats are released, the buyer when payment is confirmed received.
- **FR-048**: The rating interface MUST display 5 tappable stars; the Submit button MUST remain disabled until at least 1 star is selected.
- **FR-049**: Rating MUST be optional — users MUST be able to close the rating prompt without any penalty.
- **FR-050**: Accumulated reputation (average rating, total reviews, first trade) MUST be visible on order cards in the public order book, read as on every other screen (DS-L10N-5).
- **FR-050a**: The Account screen MUST show the user's own reputation on the active node, as the node answers `user-info` (rating, ratings received, date of the first trade, and the node's name when it has one). The app MUST ask the node at startup, when the Account screen opens, when the user picks another node, and once the user has rated the counterpart of a trade (not when the trade reaches `success`: the counterpart has not rated them yet), and MUST keep the last answer per identity and node so the screen shows it before a new one arrives. Zero ratings MUST read as "no reputation yet", never as a `0.0` rating. In full privacy mode the app MUST NOT send `user-info` and the screen MUST say that no reputation is kept in that mode (#755).

**NWC Integration**

- **FR-051**: Users MUST be able to connect a Lightning wallet via a NWC URI entered as text or scanned via QR code.
- **FR-052**: The Settings screen MUST display wallet connection status and current balance when NWC is connected.
- **FR-053**: When NWC auto-payment fails, the system MUST fall back to the appropriate manual payment flow without losing trade state.

**Navigation & App Structure**

- **FR-054**: The app MUST have a persistent 3-tab bottom navigation bar: Order Book, My Trades, Chat.
- **FR-055**: A slide-in drawer menu (from left, approximately 70% of screen width) MUST provide access to Account, Settings, Support and About, About last.
- **FR-055a**: The Support screen MUST always show Mostro's own support channels (https://t.me/MostroP2P, https://x.com/MostroP2P), which give general support and support for the default node. When the active node is a trusted community, it MUST also show that community's channels (Telegram, X, Instagram, TikTok, Discord, SimpleX, website), under the name the node selector shows, and follow the active node when the user switches. The channels are compiled into the app, copied by hand from mostro.community (`MostroP2P/community` → `src/config/communities.ts`); they MUST NOT be fetched at runtime nor taken from a node's kind 0 profile, and no email link is shown. The default node gets Mostro's channels alone; a node added by hand gets them and a note that the app knows no channels of its own. Mostro's channels stay pinned at the top while they take at most half the screen's height (with larger text or on a smaller screen they scroll with the rest, so the community is never out of reach), with a note in smaller type that they give general support and support for Mostro's node, and that each community is independent and gives support on its own channels; the community follows under its picture and name. Every channel shows the service's logo (DS-ICO-1) beside the link written out, wrapped rather than cut when it is too long for the line (a SimpleX invitation, a long random key, shows only its server); a tap opens it outside the app (#993).
- **FR-056**: The My Trades tab MUST show a red dot badge when there are unseen trade status updates.
- **FR-057**: The Notifications screen MUST be accessible from the notification bell in the app bar and MUST support "Mark all as read" and "Clear all" actions. These actions MUST NOT affect the backup reminder notification.
- **FR-057a**: Order Book is the start destination. Back (the app bar arrow and the system back button or gesture) MUST end on Order Book from every screen before it leaves the app, however the screen was reached; the My Trades and Chat tabs go back to Order Book. A tap on an OS notification MUST open Notifications on a fresh stack, Order Book under it, never over the screens the user had open. The bottom bar lights the tab of the screen shown.

**Settings & Preferences**

- **FR-058**: Users MUST be able to configure: app language (8 languages: EN, ES, IT, FR, DE, NL, PT, CA), default fiat currency, default Lightning address, relay list (add/toggle), push notification preferences, and Mostro node.
- **FR-058a**: Lightning, NWC and the Cashu wallet MUST always be active in the app. Settings MUST always show the default Lightning address, the NWC wallet and the Cashu wallet, whatever the active node's `escrow_mode` (`lightning`, `cashu` or not advertised). Lightning flows MUST keep working as they always have. The active node's escrow mode selects only the settlement flow of a trade on that node (hold invoice or Cashu escrow); it MUST NOT hide or disable any payment method.
- **FR-058b**: After the user switches the active Mostro node from Settings, accepts the switch an order link asks for, or opens a node link to a trusted node (FR-058d), the app MUST restore the account on the new node in the same sheet as Account → Refresh, which offers a retry when the node does not answer; the switch stands either way. It MUST NOT restore in full privacy mode, nor on the first-run node choice. Only one restore runs at a time: one started while another runs waits for it, and its sheet shows only its own steps (#813).
- **FR-058c**: A trade row that does not know its node (written by releases before #809) MUST take the node that names its order with the same trade index: a restore whose reply lists it, among the orders or among the disputes, or a message from the active node to the row's trade key that names the order, including the history replayed at start, except a refusal (`cant-do`), which names whatever order it refuses. Nothing else of the row changes, and a finished row adopted this way shows again as history. A finished row still without a node that started before the stale sweep first ran on a release with this rule (a time stored once per identity) MUST be deleted 72 hours after that time, never by the first sweep after the app starts, with its chat messages and without any notification, and its conversation MUST leave the Chats list; a later restore that names it rebuilds it and fetches its chat again. A row without a node in a live status is not deleted: it stays hidden until its node names it. A row that loses its node later is not deleted either (#813).
- **FR-058d**: A node link (`…/#/node?mostro=<npub | hex>`) MUST change the active node only to a node in the compiled-in trusted registry, through the Settings path: a trade in progress on the active node is named first, then the restore of FR-058b, then Book. A link to the active node opens Book. Any other node, including one the user added by hand, MUST NOT be changed to or added from the link: the app warns that the node is unknown, shows it only by its `npub` (never its kind 0 name or picture), and points to Settings. A switch that has started MUST run to its end, restore included, before a newer link opens or the user leaves the screen; a newer link MUST close a question an earlier one asked. A switch that reports failure after the choice was persisted counts as done and restores. On the first run the walkthrough comes first and keeps the link: a trusted node then completes the first run on it (selected, backup reminder armed, no restore) and opens Book instead of the node choice; an untrusted or unreadable link, or a selection that fails, leads to the node choice (#949). The app MUST take the same link when the OS hands it over, as `https://app.mostro.network/#/node?mostro=…` (that scheme and host exactly) or `mostro:node?mostro=…`; any other link on that host only opens Book, and its fragment MUST NOT be used as a route (#951).
- **FR-058e**: On the old web address (`mostro.network`) only, the order book MUST show a card about the new address, `app.mostro.network` (#958), in place of the offer to install the app; "Not now" hides it for 24 hours, it is left out in landscape where the book's fixed header has no room for it, and Settings keeps a "Move to the new address" row meanwhile. The move screen MUST check, from the core's `funds_at_risk`: trades in progress (a warning only: the restore brings them back once the node they were made on is chosen — except in full privacy mode, where the restore cannot, so they block until the user acknowledges the loss), bond payout claims and Cashu ecash (they stay in this browser: they block the move until the user acknowledges the loss, and so does a check that fails, including one whose local storage could not be opened; a payout claim stored while the screen is open is read again before the new address opens), and the backup of the 12 words (required, through the usual backup flow). Only then does it open `https://app.mostro.network/#/migrate` in a new tab, a link that carries the route and nothing else — never the words or any account data. Once the move can be made, the same screen MUST offer to forget the account in this browser, behind a confirmation that it already works on the new address: the identity is replaced with a new, empty one through the "Generate new user" path (its words, trades, chats and claims wiped), with no backup reminder for the empty one; a refusal changes nothing, and a replacement the browser could not save says so, clears the old account's state from the session and can be retried.

### Key Entities

- **Order**: A buy or sell offer published to the network. Attributes: type (buy/sell), status, fiat amount or min/max range, currency, payment methods, price type, premium, expiration time, maker reputation.
- **Trade**: An in-progress or completed exchange between a maker and a taker. Attributes: user role (buyer/seller), status, fiat amount, sats amount, payment method, creation date, peer identity, session keys.
- **Session**: Local state representing the user's participation in a specific trade. Stores role, counterparty shared encryption key, admin shared encryption key (for disputes).
- **Chat Room**: An encrypted message thread between trade parties, indexed by order ID. Supports text, encrypted images, and encrypted files.
- **Dispute**: A formal escalation of a trade conflict. Attributes: status (initiated → in-progress → resolved/seller-refunded/closed), dispute ID, admin assignment, dedicated encrypted chat.
- **Notification**: An in-app event triggered by trade lifecycle transitions. Attributes: type, icon, title, subtitle, timestamp, read status.
- **Identity / Account**: The user's cryptographic identity (12-word mnemonic, derived keys). Supports two privacy modes: Reputation and Full Privacy.

---

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A new user completes onboarding and reaches the order book in under 2 minutes from first app launch.
- **SC-002**: Users can browse, filter, and identify a suitable order in under 30 seconds without leaving the order book.
- **SC-003**: A complete trade (creation → take → payment → release) can be executed in under 10 minutes by two cooperating users.
- **SC-004**: At least 90% of trades initiated reach completion (success or mutual cancel) without requiring a dispute.
- **SC-005**: Account recovery via 12 secret words succeeds 100% of the time on a new device — users never permanently lose access to their identity.
- **SC-006**: Chat messages are delivered to the counterparty within 5 seconds under normal network conditions.
- **SC-007**: The order book loads and displays available orders within 3 seconds of opening the app on a standard mobile connection.
- **SC-008**: The app is fully localized in all 8 supported languages (EN, ES, IT, FR, DE, NL, PT, CA) with no untranslated strings visible to users.
- **SC-009**: Dispute resolution is reachable within 2 taps from the Trade Detail screen for any active trade.
- **SC-010**: When NWC is connected and responsive, the manual invoice steps are eliminated for 100% of trades.

---

## Assumptions

- The app supports dark mode (default on first launch) and light mode. Both themes must be fully implemented and switchable from Settings.
- The Mostro protocol over Nostr is the sole backend transport; no centralized server or REST API is used.
- Hold invoices are a protocol-level constraint for securing seller funds during a trade; the app cannot change this mechanism.
- The original 5 languages (EN, ES, IT, FR, DE) are covered by the existing v1 localization files; new strings follow the same format. Dutch (NL), Brazilian Portuguese (PT) and Catalan (CA) were added later.
- "Days active" in reputation refers to days since the user's first recorded rating, not account creation date.
- The app targets mobile (iOS and Android), web (PWA), and desktop (macOS, Windows, Linux) as per Constitution Principle V. Web is not optional — it must be a fully functional target from day one. Mobile is the primary design reference.
- Push notifications use a background delivery mechanism; in-app notifications handle foreground delivery.
- The Mostro node selector allows connecting to different Mostro protocol instances; the default is the production trusted node.
- Order expiration is enforced server-side by the Mostro node; the app displays a countdown but does not control it.
- All fiat currency and country flag data is loaded from a bundled asset file; no external currency API is required.
