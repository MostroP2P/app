<div align="center">

<img src="assets/images/launcher-icon.png" alt="Mostro" width="120">

# Mostro App

**Non-custodial P2P Bitcoin exchange on Lightning Network & Nostr**

Buy and sell Bitcoin for your local currency, directly with other people.<br>
No accounts, no KYC, and nobody ever holds your funds.

[![Latest release](https://img.shields.io/github/v/release/MostroP2P/app?label=release&color=8CC63F)](https://github.com/MostroP2P/app/releases/latest)
[![CI](https://github.com/MostroP2P/app/actions/workflows/ci.yml/badge.svg)](https://github.com/MostroP2P/app/actions/workflows/ci.yml)
[![License: AGPL v3](https://img.shields.io/badge/License-AGPLv3-blue.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)](https://flutter.dev)
[![Rust](https://img.shields.io/badge/Rust-1.94+-orange?logo=rust)](https://www.rust-lang.org)

<br>

<a href="https://zapstore.dev/apps/foundation.mostro.app"><img src="docs/readme/zapstore-badge.png" alt="Get it on Zapstore" height="56"></a>

<sub><b>OR DOWNLOAD IT FROM GITHUB</b></sub>

<a href="https://github.com/MostroP2P/app/releases/latest"><img src="docs/readme/android.svg" alt="Android" height="40"></a>
<a href="https://github.com/MostroP2P/app/releases/latest"><img src="docs/readme/windows.svg" alt="Windows" height="40"></a>
<a href="https://github.com/MostroP2P/app/releases/latest"><img src="docs/readme/macos.svg" alt="macOS" height="40"></a>
<a href="https://github.com/MostroP2P/app/releases/latest"><img src="docs/readme/linux.svg" alt="Linux" height="40"></a>

<sub>Nothing to install? <a href="https://app.mostro.network/">Open it in your browser</a> · On iOS, <a href="#install-the-app">sideload the release build</a></sub>

<br>

<img src="docs/zapstore/01_hero.jpg" width="33%" alt="The Mostro order book"><img src="docs/zapstore/02_hero.jpg" width="33%" alt="An encrypted chat with the other trader"><img src="docs/zapstore/03_hero.jpg" width="33%" alt="The hold invoice that locks the seller's sats">

</div>

---

## Table of Contents

1. [What is Mostro App?](#what-is-mostro-app)
2. [Screenshots](#screenshots)
3. [Progress Overview](#progress-overview)
4. [What is Mostro?](#what-is-mostro)
5. [The Mostro Protocol](#the-mostro-protocol)
6. [Architecture & Fundamentals](#architecture--fundamentals)
7. [Supported Platforms](#supported-platforms)
8. [Getting Started (Users)](#getting-started-users)
9. [Getting Started (Developers)](#getting-started-developers)
10. [Project Structure](#project-structure)
11. [Contributing](#contributing)
12. [Internationalization](#internationalization)
13. [Security](#security)
14. [License](#license)

---

## What is Mostro App?

Mostro App is the official cross-platform client for the [Mostro](https://mostro.network) peer-to-peer exchange network. It lets anyone buy or sell Bitcoin for local fiat currency using the Lightning Network — without accounts, without KYC, and without trusting a third party.

**Key features:**

- **Non-custodial** — Your keys stay on your device. No exchange holds your funds.
- **Privacy-first** — End-to-end encrypted over Nostr: NIP-44 direct messages with the Mostro daemon, and a signed kind-14 envelope for peer-to-peer and dispute chat. Optional privacy mode hides reputation data.
- **Lightning-native** — All BTC settlements happen via Lightning invoices (BOLT 11). Supports [Nostr Wallet Connect (NWC)](https://nwc.dev) for automated invoice generation.
- **Censorship-resistant** — Built on the Nostr network; no central server or domain to block.
- **Multi-platform** — Single codebase targets Android, iOS, Web (PWA), macOS, Windows, and Linux.
- **Open source** — AGPLv3 licensed. Fully auditable, no proprietary components.

---

## Screenshots

<p align="center">
  <img src="docs/zapstore/04_book.jpg" width="30%" alt="Order book: buy and sell Bitcoin, peer to peer">
  <img src="docs/zapstore/05_create.jpg" width="30%" alt="Create orders: your price, your payment methods">
  <img src="docs/zapstore/06_escrow.jpg" width="30%" alt="Lightning escrow: sats locked in a hold invoice until the trade settles">
</p>
<p align="center">
  <img src="docs/zapstore/07_chat.jpg" width="30%" alt="Private chat: encrypted over Nostr, no phone number">
  <img src="docs/zapstore/08_trades.jpg" width="30%" alt="My trades: know what each trade needs next">
  <img src="docs/zapstore/09_nodes.jpg" width="30%" alt="Choose your node: no central server to shut down">
</p>

---

## Progress Overview

Status of the client's features across the Rust core and the Flutter UI.

**Legend:** `[x]` done · `[~]` partial · `[ ]` planned

- [x] Order flow (create / take / fiat-sent / release)
- [x] Real-time order book
- [x] Order book filtering
- [x] My trades / own orders
- [x] Lightning invoice handling (add / pay hold invoice)
- [x] Rate counterpart
- [x] User ↔ user chat
- [x] User ↔ user file attachments (encrypted images and PDFs)
- [x] User ↔ admin chat
- [x] User ↔ admin file attachments
- [x] Mnemonic identity & key management (BIP-39 / BIP-32, NIP-06)
- [x] Secure storage (OS keystore)
- [x] Session restore from mnemonic
- [x] NWC (Nostr Wallet Connect)
- [x] Relay management (manual add / toggle)
- [x] Relay auto-discovery (kind 10002)
- [x] Proof-of-Work (NIP-13)
- [x] About / Mostro info
- [x] Mostro node management (add / remove / switch)
- [x] Range orders (create / take a slice / remainder republished)
- [x] Cooperative cancellation (request / accept, with a notice for each side)
- [x] In-app notifications (trade, dispute and chat events)
- [x] Announcements — signed notices from the project (kind `38387`) in Notifications, with an off switch; see `docs/ANNOUNCEMENTS.md`
- [x] Anti-abuse bond
- [x] Multi-language (en, de, es, fr, it, nl, pt)
- [x] Log report (Rust core logs, shared as a sanitized text report)
- [x] Order links — a `mostro:` link opens its order, asking before a node switch (Android, iOS, macOS, Linux, Windows; see `docs/DEEP_LINKS.md`)
- [~] Disputes — open, solver chat and evidence work; the disputes list only fills after a resume or once the dispute is opened, not at cold start nor live when the peer opens one
- [~] Lightning address — pre-fills the add-invoice screen, but is not synced to the Rust store, so Mostro never pays it directly on take
- [~] Push notifications — Android / iOS client complete; web push built but disabled until the push server supports it
- [~] Reputation / privacy mode — works within a session, but the setting does not persist across restarts
- [~] Cashu escrow — embedded wallet and seller escrow lock (phases C0–C5); pending: release / redeem, cooperative cancel, disputes / expiry, web, and the release-blocking resilience work — wallet backup / restore, proof-state reconciliation, in-flight escrows on restore, seller refund path (C6–C10, see `docs/cashu/README.md`)
- [ ] Configurable session retention
- [ ] Tor / anonymous relays

---

## What is Mostro?

Mostro is a decentralized peer-to-peer Bitcoin exchange system. It acts as a **non-custodial escrow daemon** that facilitates trades between parties who want to exchange Bitcoin (via Lightning) for fiat currency.

Unlike centralized exchanges (e.g., Binance, Coinbase), Mostro:

- Does not hold user funds or require registration
- Does not have access to trade secrets or personal data
- Cannot censor or block orders
- Relies on cryptographic proofs, not corporate trust
- Is run by independent operators — anyone can run a Mostro node

The Mostro daemon (server component) is an open-source project written in Rust: [MostroP2P/mostro](https://github.com/MostroP2P/mostro). This repository is the **mobile/desktop/web client** that talks to any Mostro daemon.

---

## The Mostro Protocol

The Mostro protocol is a message-passing specification built on top of [Nostr](https://nostr.com). All communication between clients and the Mostro daemon travels as encrypted Nostr events.

### Core Concepts

| Concept | Description |
|---------|-------------|
| **Order Book** | Mostro daemons publish pending orders as Nostr events of [Kind 38383](https://mostro.network/protocol/list_orders.html) — parameterized replaceable events. |
| **Trade Messages** | All trade actions (take order, add invoice, confirm fiat sent, release funds) are sent as NIP-44-encrypted direct messages — signed Kind 14 events authored by the per-trade key and directed to the Mostro node pubkey (Mostro protocol v2). |
| **P2P Chat** | Direct messages between buyer and seller (and dispute–admin chat) ride the [chat envelope](https://mostro.network/protocol/chat.html): a Kind 14 event signed with `K_sign` and `p`-tagged to `pub(K_conv)`, both derived from the trade-key ECDH secret, carrying a NIP-44 encrypted Kind 1 inner event signed by the sender's trade key. |
| **Hold Invoices** | The seller pays a Lightning hold invoice when taking a buy order. Funds are locked until the buyer confirms fiat receipt, then the daemon releases the HTLC. |
| **Reputation** | Each trade can result in a mutual star rating, published as a Nostr event by the daemon. |
| **Disputes** | Either party can open a dispute, escalating to a human Mostro operator for resolution. |

### Trade Flow

```
Maker creates order  →  Mostro daemon publishes Kind 38383 to relays
Taker sees order     →  sends "take-order" to daemon (NIP-44 direct, Kind 14)
Daemon responds      →  notifies both parties via NIP-44 direct DM (Kind 14)

Seller pays Lightning hold invoice (funds locked in HTLC)
Buyer submits Lightning invoice to receive sats

Fiat transfer happens off-chain (bank transfer, cash, etc.)

Buyer confirms "fiat-sent" (NIP-44 direct, Kind 14)
Seller confirms receipt  →  daemon settles hold invoice
Sats released to buyer   →  trade complete
Both parties rate each other (optional)
```

### Event Kinds Used

| Kind | Description |
|------|-------------|
| `38383` | Public order book (published by Mostro daemon) |
| `14` | NIP-44 direct DM — encrypted trade messages to/from the daemon, signed by the trade key (Mostro protocol v2) |

### Protocol Reference

- Full spec: [mostro.network/protocol](https://mostro.network/protocol)
- NIP-44 Encrypted Payloads: [github.com/nostr-protocol/nips/blob/master/44.md](https://github.com/nostr-protocol/nips/blob/master/44.md)
- Order Kind 38383: [mostro.network/protocol/list_orders.html](https://mostro.network/protocol/list_orders.html)

#### Supported NIPs & BUDs

| Spec | Used for |
|------|----------|
| [NIP-06](https://github.com/nostr-protocol/nips/blob/master/06.md) | Key derivation from a BIP-39 mnemonic (`rust/src/crypto/keys.rs`) |
| [NIP-13](https://github.com/nostr-protocol/nips/blob/master/13.md) | Proof-of-work mining on outgoing events, to the daemon's required difficulty (`rust/src/mostro/pow.rs`) |
| [NIP-44](https://github.com/nostr-protocol/nips/blob/master/44.md) | Encrypted payloads — daemon messages and the peer/dispute chat envelope (`rust/src/crypto/ecdh.rs`, `rust/src/nostr/transport.rs`) |
| [NIP-47](https://github.com/nostr-protocol/nips/blob/master/47.md) | Nostr Wallet Connect, for paying invoices from a connected wallet (`rust/src/nwc/client.rs`) |
| [NIP-69](https://github.com/nostr-protocol/nips/blob/master/69.md) | Public order-book status (`s` tag on Kind 38383) |
| [BUD-01](https://github.com/hzrd149/blossom/blob/master/buds/01.md) | Blob retrieval (`GET /<sha256>`) for encrypted file attachments (`rust/src/nostr/blossom.rs`) |

**Not used:** NIP-59 (gift wrap) was dropped from peer and dispute chat in #246/#254 — this client neither reads nor writes Kind 1059. Chat instead rides a custom Kind-14 envelope (see "P2P Chat" above), which is *not* NIP-17 despite sharing its kind number.

**Partial / known gap:** file uploads are not BUD-02 compliant as written — `try_upload` in `rust/src/nostr/blossom.rs` sends `PUT /{sha256}` instead of BUD-02's `PUT /upload`. Tracked in #341. The Kind-24242 authorization event is implemented correctly (that mechanism is [BUD-11](https://github.com/hzrd149/blossom/blob/master/buds/11.md), not BUD-02 — the code comment mislabels this too, also noted in #341); only the upload path itself is wrong. File content encryption (ChaCha20-Poly1305) happens application-side before upload and is not part of any BUD.

---

## Architecture & Fundamentals

Mostro App uses a **split-architecture** model: all cryptography, protocol logic, and network I/O live in a Rust core; the UI shell is written in Flutter/Dart.

```text
┌─────────────────────────────────────────────┐
│               Flutter / Dart UI             │
│  Riverpod state · GoRouter · Material 3     │
│  Sembast (UI-layer persistence, all plats.) │
└──────────────────┬──────────────────────────┘
                   │  flutter_rust_bridge 2.x (FFI / WASM)
┌──────────────────▼──────────────────────────┐
│                  Rust Core                  │
│                                             │
│  nostr-sdk 0.45   →  relay pool, NIP-44     │
│  mostro-core 0.17 →  protocol FSM, types,   │
│                      transport              │
│  bip32 / bip39    →  HD key derivation      │
│  k256             →  secp256k1 ECDH         │
│  chacha20poly1305 →  file encryption        │
│                                             │
│  SQLite (native)  ·  IndexedDB (WASM/web)   │
└─────────────────────────────────────────────┘
```

### Design Principles

- **Offline-first** — Orders and trade state persist locally; outbound messages are queued and retried when relay connectivity is restored.
- **Identity via BIP-32/39** — The master identity key is derived from a BIP-39 mnemonic. Per-trade ephemeral keys are derived via BIP-32 path `m/44'/1237'/38383'/0/N` to prevent cross-trade correlation.
- **Zero server dependency** — The app can function with any compliant Mostro node. The default node pubkey is configurable in settings.
- **Type-safe bridge** — The Rust API surface is defined through `flutter_rust_bridge` annotations; all Dart–Rust interactions are generated, never hand-written.
- **Platform parity** — Web builds use `wasm-pack` to compile the Rust core to WASM; storage and async runtime are feature-gated per target.

### Tech Stack

| Layer | Technology | Version |
|-------|-----------|---------|
| UI Framework | Flutter | 3.x |
| UI Language | Dart | 3.x |
| Core Language | Rust | 1.94+ stable |
| Rust–Dart Bridge | flutter_rust_bridge | 2.11.1 |
| State Management | Riverpod | 2.6.1 |
| Routing | GoRouter | 14.8.1 |
| Nostr Protocol | nostr-sdk | 0.45 |
| Mostro Types / FSM / Transport | mostro-core | 0.17.3 |
| UI-layer Persistence | Sembast | 3.8.2 |
| Protocol Persistence (native) | SQLite via sqlx | 0.8 |
| Protocol Persistence (web) | IndexedDB | 0.4 |
| HD Key Derivation | bip32 / bip39 | 0.5 / 2 |
| ECDH (P2P chat keys) | k256 | 0.13 |
| File Encryption | chacha20poly1305 | 0.10 |
| Async Runtime (native) | tokio | 1 |
| Async Runtime (web) | wasm-bindgen-futures | 0.4 |
| Wallet Integration | Nostr Wallet Connect | NWC spec |

---

## Supported Platforms

| Platform | Runs on | Get it |
|----------|---------|--------|
| Android | 7.0 or later | [Zapstore](https://zapstore.dev/apps/foundation.mostro.app) or an APK from the [latest release](https://github.com/MostroP2P/app/releases/latest) |
| iOS | 14 or later | Unsigned `.ipa` to sideload, from the [latest release](https://github.com/MostroP2P/app/releases/latest) |
| Web (PWA) | A modern browser, over HTTPS | [app.mostro.network](https://app.mostro.network/) |
| macOS | 10.15 or later, Apple Silicon and Intel | `.zip` from the [latest release](https://github.com/MostroP2P/app/releases/latest) |
| Windows | 10 or later, x86-64 | `.zip` from the [latest release](https://github.com/MostroP2P/app/releases/latest) |
| Linux | x86-64, glibc 2.35 or later (GTK 3) | `.tar.gz` from the [latest release](https://github.com/MostroP2P/app/releases/latest) |

---

## Getting Started (Users)

### Install the App

**Android**

Install it from [Zapstore](https://zapstore.dev/apps/foundation.mostro.app), which also keeps it
up to date, or download an APK from the [latest release](https://github.com/MostroP2P/app/releases/latest):
`arm64-v8a` for any modern phone, `armeabi-v7a` for old or entry-level phones that run a 32-bit
Android. If unsure, try `arm64-v8a` first.

**Windows · macOS · Linux**

Download the build for your system from the [latest release](https://github.com/MostroP2P/app/releases/latest).
They are not signed by Microsoft or notarized by Apple yet, so the first launch takes one extra step:

<details>
<summary><b>Windows</b> — unzip and run <code>mostro.exe</code></summary>

Unzip the whole folder and start `mostro.exe` from inside it; the DLLs and `data\` next to it
are part of the app. The build carries no Authenticode signature, so **SmartScreen** shows
*"Windows protected your PC"*: choose **More info → Run anyway**.

</details>

<details>
<summary><b>macOS</b> — allow an app Apple has not notarized</summary>

The app is ad-hoc signed and **not notarized**, so Gatekeeper refuses it on a double click
(*"cannot be opened"* or *"is damaged"*). Unzip it, move `mostro.app` to Applications and clear
the quarantine flag once:

```bash
xattr -dr com.apple.quarantine /Applications/mostro.app
```

</details>

<details>
<summary><b>Linux</b> — unpack and run</summary>

```bash
mkdir mostro && tar -xzf mostro-*-linux-x64.tar.gz -C mostro && ./mostro/mostro
```

Keep the folder together: the `mostro` binary loads `lib/` and `data/` from next to itself. It
needs GTK 3 and **libsecret** with a running keyring (GNOME Keyring, KWallet), which is where your
keys are stored. To add Mostro to your application menu, with its icon, run `./mostro/install.sh`
once (`--uninstall` removes it).

</details>

Every release lists its files in `SHA256SUMS.txt`. Check a download against it, from the folder
that holds both:

```bash
# Linux
sha256sum -c SHA256SUMS.txt --ignore-missing
# macOS
grep macos-universal SHA256SUMS.txt | shasum -a 256 -c
```

```powershell
# Windows (PowerShell): the Hash it prints must match the zip's line in SHA256SUMS.txt
Get-FileHash .\mostro-*-windows-x64.zip
```

**iOS**

There is no App Store or TestFlight build yet. Each release carries an **unsigned** `.ipa`, meant
to be sideloaded with a tool that re-signs it with your own Apple ID (AltStore, Sideloadly or
Xcode). Apps signed with a free Apple ID expire after 7 days, and push notifications do not work
in a re-signed build. You can also build it from source with Xcode.

**Web**

Open **<https://app.mostro.network/>** in a modern browser — it serves the latest build of
`main`. No native app is installed and nothing is uploaded: the identity is generated
in your browser and stays there, and the app talks to Nostr relays directly.
The web app used to live at `https://mostro.network/app/`, which still serves the same build
while users move ([#958](https://github.com/MostroP2P/app/issues/958)). A browser keeps each
address's data apart, so an account opened there moves by backing up its 12 words and importing
them on the new address. **Start from the old address** (Settings → "Move to the new address"):
the words bring back your identity and, through a restore, your trades, but not what only that
browser holds — open bond payout claims, Cashu ecash, and trades made in full privacy mode.
The guide lists them first, so you can settle them before you move.

The very first visit reloads itself once while it installs the service worker that supplies
the cross-origin isolation headers the Rust core needs; that is expected. Two requirements
follow from it: the page must be loaded over **HTTPS** (a service worker needs a secure
context), and a browser with service workers disabled cannot run the web client.

### First Run

1. On first launch, the app generates a BIP-39 mnemonic seed phrase.
2. **Back up your seed phrase immediately** — it is the only way to recover your identity and trade history.
3. Configure your preferred Mostro node pubkey and Nostr relays in **Settings → Relays**.
4. (Optional) Connect a Lightning wallet via **Settings → Connect Wallet** (Nostr Wallet Connect) for automated invoice handling.

---

## Getting Started (Developers)

### Prerequisites

Make sure the following tools are installed on your system:

| Tool | Version | Install |
|------|---------|---------|
| Flutter SDK | 3.x stable | [flutter.dev/docs/get-started](https://flutter.dev/docs/get-started/install) |
| Rust toolchain | 1.94+ stable | `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \| sh` |
| WASM target | — | `rustup target add wasm32-unknown-unknown` |
| wasm-pack | latest | `cargo install wasm-pack` |
| Rust nightly + `rust-src` (web only) | — | `rustup toolchain install nightly && rustup component add rust-src --toolchain nightly` |
| flutter_rust_bridge CLI | 2.11.1 | `cargo install flutter_rust_bridge_codegen --version 2.11.1 --locked` |
| Linux desktop toolchain (Debian/Ubuntu) | — | `sudo apt-get install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-dev lld` |
| Xcode (macOS / iOS only) | 15+ | Mac App Store |
| Android Studio / NDK (Android only) | latest | [developer.android.com](https://developer.android.com/studio) |

### Clone & Setup

```bash
git clone https://github.com/MostroP2P/app.git
cd app

# Install Dart/Flutter dependencies
flutter pub get

# Install the flutter_rust_bridge codegen CLI at the pinned version.
# It MUST match `flutter_rust_bridge` in pubspec.yaml and rust/Cargo.toml (2.11.1):
# a mismatched CLI generates bindings that fail to compile, with an error that
# never mentions versions. Re-running this is cheap if it is already installed.
cargo install flutter_rust_bridge_codegen --version 2.11.1 --locked

# Verify the Rust core compiles
cd rust && cargo build && cd ..

# Regenerate flutter_rust_bridge bindings (needed after any Rust API change).
# The wrapper checks your CLI against the pin before generating.
./scripts/frb-generate.sh
```

### Run

```bash
# Auto-detect connected device
flutter run

# Target a specific platform
flutter run -d android
flutter run -d ios
flutter run -d chrome        # Web — needs extra steps, see "Running on Web" below
flutter run -d macos
flutter run -d windows
flutter run -d linux
```

### Running on Web

Web needs two steps that the other platforms don't. On native, the Flutter build
compiles the Rust core for you; on web it does **not** — you compile the Rust core to
WebAssembly yourself, and the page must be served with cross-origin isolation headers.
Skip either step and the app builds but shows a **blank page**.

**One-time prerequisites** — in addition to the table above. The wasm build compiles
the Rust core with `-Z build-std`, which requires a nightly toolchain with `rust-src`
(and the wasm target on that same nightly toolchain):

```bash
rustup toolchain install nightly
rustup component add rust-src --toolchain nightly
rustup target add wasm32-unknown-unknown --toolchain nightly
cargo install wasm-pack
```

**1. Compile the Rust core to WASM.** This produces `web/pkg/` (`rust.js` +
`rust_bg.wasm`). Re-run it after any change under `rust/src/`:

```bash
./scripts/build-web.sh              # add --release for an optimized build
```

Do **not** run `flutter_rust_bridge_codegen build-web` directly: on current nightly it
silently produces WASM without shared memory, which crashes at runtime with
`DataCloneError: ... #<Memory> could not be cloned` when FRB spawns its worker pool.
The script adds the required linker flags and verifies the output (see issue #212).

If you skip this step entirely, the console shows `Refused to execute script from
'.../pkg/rust.js' because its MIME type ('text/html') is not executable` — the WASM was
never built.

**2. Run in Chrome with cross-origin isolation headers.** The Rust core uses
`SharedArrayBuffer`, which browsers enable only under COOP/COEP:

```bash
flutter run -d chrome \
  --web-header "Cross-Origin-Opener-Policy=same-origin" \
  --web-header "Cross-Origin-Embedder-Policy=require-corp"
```

Without the headers the console shows `Buffers cannot be shared due to missing
cross-origin headers` and the page stays blank.

On first launch the app generates an identity and connects to relays; you should see the
order book populate from the daemon's Kind 38383 events without running anything locally.

### Deploying the web client

`main` is published automatically on every merge to two addresses, built from the same commit
([#958](https://github.com/MostroP2P/app/issues/958)):

- **<https://app.mostro.network/>**, the web app's address, built at the origin root and
  deployed by the [`MostroP2P/app-web`](https://github.com/MostroP2P/app-web) repository
  (its workflow is kept in [`tool/app_web/`](tool/app_web/)), which
  [`.github/workflows/deploy-pages.yml`](.github/workflows/deploy-pages.yml) triggers after
  its own deploy when the `APP_WEB_REPOSITORY` variable is set. That run is separate and not
  awaited: it lands a few minutes later, and if it fails the address keeps the previous build
  until the next merge;
- `https://mostro.network/app/`, the former address, kept during the move by
  `deploy-pages.yml` itself. (The organization serves its Pages sites from that domain, so
  this project page lives under `mostro.network/app/` rather than `mostrop2p.github.io/app/`,
  which 301s to it.)
The build itself lives in the reusable
[`.github/workflows/web-build.yml`](.github/workflows/web-build.yml), which the deploy calls
and **CI also runs on every pull request** — so a change that breaks the web target fails
before it lands, and what CI validates cannot drift from what ships. It runs the same steps as
above (`scripts/frb-generate.sh`, then `scripts/build-web.sh --release`) and finishes with:

```bash
flutter build web --release --base-href "/app/" --pwa-strategy=none
```

It then verifies the bundle and smoke-tests it in headless Chrome
([`test/web/smoke/smoke.mjs`](test/web/smoke/smoke.mjs)): the release bundle is served
cross-origin isolated under `/app/`, and the test asserts the page is isolated, the Flutter
view mounted, startup finished (so the Rust bridge answered), and nothing errored. Static
checks alone cannot catch that — every blank-page cause below greps perfectly clean.

Three things make it work on a static host that cannot set HTTP headers:

- **`web/coi-serviceworker.min.js`** (vendored, MIT — see `web/coi-serviceworker.LICENSE`)
  is loaded as the first script in `web/index.html`. It installs a service worker that
  re-serves every request with the COOP/COEP headers injected, which is what makes
  `SharedArrayBuffer` — and therefore the Rust core's wasm threads — available. The cost is
  one automatic reload on a visitor's first load. It stays out of the way during local
  development, where the headers already come from `--web-header`.
- **`--base-href "/app/"`** — project pages are served from a sub-path; without it every
  asset 404s and the page is blank.
- **`--pwa-strategy=none`** — Flutter's own (deprecated) service worker would register over
  the same scope and evict the isolation shim, silently un-isolating the page. Offline
  caching is the trade-off. The app is still installable from the browser (Install app,
  or Add to Home Screen on iOS): that comes from `web/manifest.json` and its icons, not
  from that worker. The icons are generated from the Mostro art by `flutter_launcher_icons`
  (see its `web` block in `pubspec.yaml`).

The shim registers a service worker, which browsers only allow in a **secure context** — the
site has to be reachable over HTTPS (Pages: *Settings → Pages → Enforce HTTPS*), or the page
loads un-isolated and stays blank.

Deploying elsewhere works too, but the bundle is not portable across paths: `--base-href`
is baked in at build time, so rebuild with the path the site is actually served from
(`/` at a domain root, `/whatever/` under a sub-path). What carries over unchanged is the
isolation choice — either set `Cross-Origin-Opener-Policy: same-origin` and
`Cross-Origin-Embedder-Policy: require-corp` at the server/CDN and drop the shim, or keep
the shim and let it supply them.

### Build for Production

```bash
# Android APK
flutter build apk --release

# Android App Bundle (Play Store)
flutter build appbundle --release

# iOS
flutter build ios --release

# Web — compile the Rust core first (see "Running on Web"), then:
./scripts/build-web.sh --release
flutter build web --release --base-href "/app/" --pwa-strategy=none

# macOS
flutter build macos --release

# Windows
flutter build windows --release

# Linux
flutter build linux --release
```

### Testing

```bash
# Rust unit tests
cargo test

# Rust linter (must pass with zero warnings)
cargo clippy -- -D warnings

# Flutter static analysis
flutter analyze

# Flutter tests
flutter test
```

All CI checks must pass before merging. Run both suites locally before opening a PR.

### Regenerating the Bridge

If you modify any `#[frb]`-annotated Rust function in `rust/src/api/`:

```bash
./scripts/frb-generate.sh
```

This wraps `flutter_rust_bridge_codegen generate` and refuses to run when your local codegen CLI does not match the version pinned in `pubspec.yaml` — generating with a mismatched CLI produces bindings that fail to compile. Pass `--check` to verify without generating.

> **Do not hand-edit** files under `lib/src/rust/` — they are auto-generated and will be overwritten on the next codegen run. They are **committed**: commit the regenerated files in the same commit as the `rust/src/api/` change, and CI fails if they drift. See [CONTRIBUTING.md → Generated code](CONTRIBUTING.md#generated-code), which also covers resolving conflicts in them.

---

## Project Structure

```
app/
├── lib/                        # Flutter/Dart UI shell
│   ├── core/                   #   App root, routing (GoRouter), theme, design tokens
│   ├── features/               #   Feature modules (one per user flow)
│   │   ├── walkthrough/        #     Onboarding flow
│   │   ├── home/               #     Order book + filters
│   │   ├── order/              #     Create / take order, invoices
│   │   ├── trades/             #     Active trades, trade detail
│   │   ├── chat/               #     P2P encrypted chat
│   │   ├── disputes/           #     Dispute management
│   │   ├── rate/               #     Post-trade rating
│   │   ├── notifications/      #     Notification center
│   │   ├── drawer/             #     Navigation drawer / side menu
│   │   ├── account/            #     Identity, key backup
│   │   ├── about/              #     Mostro node info
│   │   └── settings/           #     Relays, wallet, preferences
│   ├── shared/                 #   Cross-feature providers, widgets, utils
│   ├── l10n/                   #   Localization strings (EN, ES, IT, FR, DE, NL, PT)
│   └── src/rust/               #   Auto-generated Rust bridge (DO NOT EDIT)
│
├── rust/                       # Rust core
│   └── src/
│       ├── api/                #   Public bridge API surface (9 modules)
│       ├── crypto/             #   BIP-32/39 derivation, ECDH, file encryption
│       ├── db/                 #   SQLite (native) / IndexedDB (WASM)
│       ├── mostro/             #   Protocol FSM & state machine
│       ├── nostr/              #   Relay pool, message envelopes, event parsers
│       ├── nwc/                #   Nostr Wallet Connect client
│       └── queue/              #   Offline outbound message queue
│
├── rust_builder/               # iOS/macOS Cargokit build integration
├── test/                       # Flutter widget tests
├── specs/                      # Design specs, planning docs, API contracts
├── assets/                     # Walkthrough images, fiat currency data
├── pubspec.yaml                # Dart/Flutter manifest
└── rust/Cargo.toml             # Rust manifest
```

---

## Contributing

Contributions are welcome. Please read this section before opening an issue or pull request.

### Reporting Bugs

1. Search [existing issues](../../issues) first to avoid duplicates.
2. Open a new issue using the **Bug Report** template.
3. Include: platform, Flutter/Rust versions, reproduction steps, and relevant logs (`flutter run --verbose` or `adb logcat`).

### Requesting Features

1. Open a [Feature Request](../../issues/new) issue.
2. Describe the use case — what problem does it solve and who benefits?
3. Features that align with the Mostro protocol roadmap are prioritized.

### Submitting a Pull Request

1. **Fork** the repository and create a branch from `main`:
   ```bash
   git checkout -b feat/your-feature-name
   ```

2. **Follow the code style:**
   - Dart: standard Flutter conventions, enforced by `analysis_options.yaml`
   - Rust: `cargo fmt` + `cargo clippy -- -D warnings` (zero warnings required)
   - Commits: use [Conventional Commits](https://www.conventionalcommits.org/) — `feat:`, `fix:`, `refactor:`, `docs:`, `test:`

3. **Write tests** for any new Rust API functions. Flutter widget tests are encouraged for new screens.

4. **Keep PRs focused** — one concern per PR. Large refactors should be discussed in an issue first.

5. **Ensure all checks pass locally** before pushing:
   ```bash
   cargo test && cargo clippy -- -D warnings
   flutter analyze && flutter test
   ```

6. Open the PR against `main`, fill in the PR template, and link the related issue.

7. Maintainers will review within a few days. Address feedback with new commits — do not force-push a branch under review.

### Branch Policy

| Branch pattern | Purpose |
|----------------|---------|
| `main` | Protected — requires passing CI and one approving review |
| `feat/<name>` | New features |
| `fix/<name>` | Bug fixes |
| `docs/<name>` | Documentation only |
| `refactor/<name>` | Code restructuring without behavior change |

### Development Notes

- **Bridge changes:** Any modification to `rust/src/api/` requires re-running `./scripts/frb-generate.sh` and committing the regenerated files with the change. For conflicts in them, see [CONTRIBUTING.md → Generated code](CONTRIBUTING.md#generated-code).
- **Serde conventions:** `mostro-core` uses `#[serde(rename_all = "kebab-case")]` — all protocol status strings on the wire are kebab-case (e.g., `"waiting-buyer-invoice"`, `"fiat-sent"`, `"in-progress"`).
- **`pub` vs `pub(crate)`:** Only types that must be exposed to the Dart bridge should be `pub`. Internal helpers and types wrapping `nostr-sdk` structs should be `pub(crate)` to prevent broken FRB stub generation.
- **Key derivation:** Per-trade keys follow BIP-32 path `m/44'/1237'/38383'/0/N`. Never reuse the master identity key for trade-level messages.
- **Offline-first:** New trade actions must go through the outbound message queue (`rust/src/queue/`) so they are retried on reconnect. Do not call the relay client directly from action handlers.

### Code of Conduct

This project follows the [Contributor Covenant Code of Conduct](https://www.contributor-covenant.org/version/2/1/code_of_conduct/). Be respectful, constructive, and inclusive. Violations can be reported to the maintainers via the contact listed in the GitHub organization profile.

---

## Internationalization

The app is localized in:

| Language | Code | File |
|----------|------|------|
| English | `en` | `lib/l10n/app_en.arb` |
| Spanish | `es` | `lib/l10n/app_es.arb` |
| Italian | `it` | `lib/l10n/app_it.arb` |
| French | `fr` | `lib/l10n/app_fr.arb` |
| German | `de` | `lib/l10n/app_de.arb` |
| Dutch | `nl` | `lib/l10n/app_nl.arb` |
| Portuguese (Brazil) | `pt` | `lib/l10n/app_pt.arb` |

To add a new language:

1. Copy `lib/l10n/app_en.arb` to `lib/l10n/app_<code>.arb`
2. Translate all string values (keep the `"@@locale"` key correct)
3. Run `flutter gen-l10n` to regenerate the Dart localizations — it auto-detects the new `.arb` file (no `l10n.yaml` change needed)
4. Register the language in the places that keep their own list:
   - `lib/features/settings/widgets/language_selector.dart`: the English and native name in `languageNames` (the picker already lists every `.arb` file; without a name it shows the bare code)
   - `rust/src/api/settings.rs`: the code in `SUPPORTED_LOCALES`, then `./scripts/frb-generate.sh`
   - `rust/src/nostr/announcements.rs`: the code in its own `SUPPORTED_LOCALES`, the locales every announcement carries (and the test fixtures that list them)
   - `web/push_worker_logic.js`: the locale's `pushNewMessageBody` in `CHAT_WAKE_BODIES` (a service worker cannot read `.arb` files)
   - `specs/006-announcement-channel/spec.md`: the locales every announcement must carry, in the rule and in the JSON example
   - `linux/packaging/foundation.mostro.app.desktop`: the menu's `GenericName[<code>]` and `Comment[<code>]`
5. Run `flutter test` and `cargo test`: `test/l10n/locale_lists_test.dart` checks the picker names, the Rust list, the push worker and spec 006 against the `.arb` files, and `test/ci/desktop_icons_test.dart` the Linux menu entry, so a place missed in step 4 fails there
6. Open a PR — translation contributions are always welcome

---

## Security

### Responsible Disclosure

If you discover a security vulnerability, **please do not open a public issue.** Instead:

- Open a [GitHub Security Advisory](../../security/advisories/new) (preferred), or
- Email the maintainers directly via the contact in the GitHub organization profile.

We aim to acknowledge reports within 72 hours and provide a fix within 30 days for critical issues.

### Security Model

- **Keys never leave the device** — the BIP-39 seed is stored in platform secure storage (`flutter_secure_storage`, backed by Android Keystore / iOS Keychain / Linux SecretService).
- **End-to-end encrypted trade messages** — all communication between the app and the Mostro daemon uses NIP-44 encrypted direct messages (secp256k1 ECDH + ChaCha20 + HMAC-SHA256). Peer-to-peer and dispute chat use the signed kind-14 chat envelope, whose author is pinned to the conversation key so third parties cannot inject messages.
- **Per-trade ephemeral keys** — a new BIP-32 child key is derived for each trade, preventing cross-trade correlation even if a single trade key is compromised.
- **The Mostro daemon never sees plaintext** — all messages are encrypted to the daemon's public key; only the holder of the corresponding private key can decrypt them.
- **No telemetry** — the app does not collect analytics, crash reports, or any usage data.

---

## License

GNU Affero General Public License v3.0 or later

See [LICENSE](LICENSE) for the full text.

---

*Mostro App is an independent open-source project. It is not affiliated with any centralized exchange or financial institution.*
