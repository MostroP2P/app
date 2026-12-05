# Feature Specification: Update Notice — "a newer release is out"

**Feature Branch**: `feat/update-available-notice`
**Created**: 2026-12-02
**Status**: Built — the reader in `rust/src/nostr/app_update.rs`, the stored version and the
bridge in `rust/src/api/app_update.rs`, the links in
`lib/features/app_update/update_links.dart`, the banner in
`lib/features/notifications/screens/notifications_screen.dart`, the dialog in
`lib/features/app_update/widgets/update_dialog.dart`
**Input**: When a new release is published, the app says so and takes the user to it.
**Issue**: [#952](https://github.com/MostroP2P/app/issues/952)

---

## 1. Context

An install from a GitHub APK has no store behind it: nothing tells its user that 2.2 is out.
The announcement channel (`specs/006-announcement-channel`) can carry that message, but a
person has to write it in seven languages and sign it with an offline key on every release.

A signed statement that a release exists is already published, by the release itself.

## 2. The source

The `zapstore` job of `.github/workflows/release.yml` runs `zsp publish` once the GitHub
release is out. Among the events it signs is a kind `30063`, one per release:

```json
{
  "kind": 30063,
  "pubkey": "dbe0b1bed081547501dadfe1f40da8ea1c79ea202141d42d8ad746f0faca3a9a",
  "tags": [
    ["i", "foundation.mostro.app"],
    ["version", "2.1.3"],
    ["d", "foundation.mostro.app@2.1.3"],
    ["f", "android-arm64-v8a"]
  ]
}
```

| Fact | Consequence |
|---|---|
| The author is the project's Zapstore key (`zapstore.yaml`, `pubkey`), held as a CI secret | It is pinned in the app, as an `npub`. A test holds it equal to `zapstore.yaml` |
| The same key publishes other apps of the project | The author does not identify the app. The `i` tag does: the Android application id |
| The event is published after the GitHub release | A notice never points at a release that is not downloadable yet |
| The job can fail or wait for approval | No event, no notice for that release. Nothing else is affected |
| `zsp` writes it to `wss://relay.zapstore.dev` only | See §4 |

## 3. What is read from an event

**The version, and nothing else.** Not the content, not a URL, not a date.

An event is a release of this app when, in this order:

1. its kind is `30063`;
2. its author is the pinned key;
3. its signature verifies — `event.verify()`, called at the point of use;
4. its `i` tag is exactly `foundation.mostro.app`;
5. its `version` tag is `MAJOR.MINOR.PATCH` and nothing more: no pre-release, no build
   metadata, no `v`, no short form;
6. its `d` tag is `foundation.mostro.app@<version>`.

Anything else is dropped without a word. Rule 5 is also what makes the version safe to put
in a link (§5.3).

The key lives in CI, not offline like the announcement keys. What it can do here is bounded
by this section: make a notice appear that names a version number. The links are the app's.

**Which release.** The highest version among the answers, by semver — not the newest
event. A patch to an older line is published after the latest release and is not it.

**Compared with** the version the build carries, `CARGO_PKG_VERSION`, held equal to
`pubspec.yaml` by a test (specs/006 §4.3). Only a strictly higher version is an update.

## 4. Reading it

Two sources, asked at once:

- **The app's relay pool.** The release workflow copies the signed event to the default
  relays after `zsp publish` (§6). A relay that refuses the kind is skipped.
- **`wss://relay.zapstore.dev`**, through a client that lives for one lookup, like the one
  a `mostro:` link uses: the relay never joins the pool, is never persisted, and gets none
  of the long-lived subscriptions. This is where the event is certain to be.

The lookup is one request, never a subscription. It runs when the pool comes online and on
resume, detached — nothing waits for it, and it sits after `subscribe_orders()`. After a
lookup that found a release the next one waits six hours; after one nobody answered, ten
minutes. Each lookup tells Zapstore's relay the device's address; that is its whole cost.

**Web does none of this.** The web app is deployed from `main`, not from a tag: there is
nothing to install. Rust answers "no update" there without asking anyone.

### 4.1 The stored version

The highest release seen is kept in `settings` under `app_update_latest_version`, so the
notice shows at launch before any relay answers.

- It is **device-scoped**: an identity change leaves it. A new identity is still on the old
  build.
- A lookup that finds an older release than the stored one changes nothing: one relay
  behind the others does not withdraw a notice.
- It is dropped when the installed version reaches it. **Updating is the only thing that
  clears the notice.**

## 5. The notice

### 5.1 Notifications

A fixed banner at the top of the list, built like the backup reminder. When both show, the
backup reminder comes first and the update under it.

It is not a notification: it has no read state, no swipe, and "Clear all" leaves it. There
is no setting that turns it off.

### 5.2 The bell

While the notice shows, the bell carries its red dot — the one the backup reminder and a
security announcement use — and shakes once when it appears. The dot hides the unread
count for as long as the update is pending; that is accepted. Its semantic label names the
update, after a security announcement and the backup reminder.

Nothing interrupts: no dialog, no snack bar, no takeover on launch (specs/006 §6.3).

### 5.3 Where it sends the user

Tapping the banner opens a centred dialog (`MostroDialog`) with one suggested place as its
answer, the others as links, and "Not now" as the way out — the banner stays.

| Install | Suggested | Also |
|---|---|---|
| Android `arm64-v8a`, installed by `dev.zapstore.app` | Zapstore | release page |
| Android `arm64-v8a`, any other source | the `arm64-v8a` APK | release page, Zapstore |
| Android `armeabi-v7a` | the `armeabi-v7a` APK | release page |
| Linux, Windows, macOS, iOS, any other Android build | release page | — |

- **The release page** — `https://github.com/MostroP2P/app/releases/tag/vX.Y.Z` — is always
  offered. It does not depend on a file's name.
- **The APK** is `…/releases/download/vX.Y.Z/mostro-vX.Y.Z-<abi>.apk`, built by the app from
  the version and the ABI Rust was compiled for. The names are the ones
  `tool/release/downloads.dart` gives; a test holds them equal.
- **Zapstore** is `https://zapstore.dev/apps/foundation.mostro.app`, a verified app link:
  it opens Zapstore when installed and its website otherwise. Zapstore lists the 64-bit APK
  only, so a 32-bit build is never sent there. An app Zapstore installed is suggested
  Zapstore because it owns that app's updates.
- **The installer** is read on Android with `getInstallSourceInfo` for the app's own
  package (no permission), over a platform channel. No answer costs only the ordering.

Every link opens outside the app. The app downloads and installs nothing itself.

## 6. The release workflow

After `zsp publish`, the `zapstore` job copies the release event it just signed, unchanged,
to the relays of `rust/src/config.rs` (`DEFAULT_RELAYS`). It needs no secret: the event is
already signed. A relay that refuses it produces a warning, never a failed release — the
app reads Zapstore's relay too.

## 7. Out of scope

- Forcing an update, or a minimum supported version.
- Downloading or installing from inside the app.
- A line in the About screen.
- Google Play.
- Telling installs that predate this feature: the release that ships it needs one
  announcement (kind 38387) to reach them.
