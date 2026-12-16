# Feature Specification: Device Clock — "your clock is wrong"

**Feature Branch**: `feat/device-clock-check`
**Created**: 2026-12-12
**Status**: Built — the check in `rust/src/api/device_clock.rs`, its state in
`lib/features/device_clock/providers/device_clock_provider.dart`, the card in
`lib/features/device_clock/widgets/device_clock_card.dart`
**Input**: The app checks the device clock at startup and tells the user when it is off, or
when it could not be checked.
**Issue**: [#984](https://github.com/MostroP2P/app/issues/984)

---

## 1. Context

The app dates its events with the device clock. mostrod v0.20.4 drops a message more than 10 s
old or more than 50 s ahead, without a reply; the peer chat tolerates 60 s; an NWC request can
time out when the device runs ahead. Nothing pointed the user to the clock.

## 2. The reference

The `Date` header of an HTTPS answer from the relays the user already has. No new host is
contacted.

| Rule | Why |
|---|---|
| Up to three active `wss://` relays, connected ones first | One wrong relay is outvoted |
| Relays that share an address are asked once | One server must not get two votes |
| `ws://` and `.onion` relays are not asked | No certificate behind the answer; no Tor in the app |
| Only the host is asked, and no redirect is followed | A relay URL may carry a token; a redirect leads elsewhere |
| An answer with an `Age` other than 0 is not a reading | A cache keeps the date it stored |
| An answer slower than 4 s is not a reading | Half of the round trip is the error it may carry |
| The median counts when more than half of the readings are within 3 s of it | Two relays that contradict each other settle nothing |
| A pass during which the clock was set is not a result | Its readings are of the clock before |

The HTTP status does not matter. A pass without a result is repeated once after 3 s.

A clock months off makes the relays' certificates look invalid, so no relay answers. That is the
"could not check" notice, whose text asks for the same fix.

## 3. The answer

| Answer | When | Notice |
|---|---|---|
| `InSync` | Off by 5 s or less | None |
| `Off` | Off by more than 5 s | Amber. Says the direction and the size. It cannot be closed |
| `Unverified` | No reference, or relays that disagree | Neutral. Says the clock could not be checked and why it matters, never that it is wrong. It can be closed until the next launch |
| `Unsupported` | Web: a page cannot read another origin's `Date` | None |

The measured offset is logged under `clock`, so a shared log report shows it.

## 4. When it runs

At launch, without delaying it; on every resume; on "Retry"; and when the relays come back
after a check without an answer. A check without an answer does not withdraw an `Off` notice.

Nothing runs in the Mortsom test environment, whose relays are `ws://`.

## 5. Out of scope

- Correcting the offset: events keep the device's time.
- The margin of the NWC `since` filter. An offset under 5 s can still break NWC.
