// Copies the release event `zsp publish` signed to the app's default relays
// (specs/007-update-notice §6).
//
//   node tool/release/copy_release_event.mjs v2.1.3
//
// zsp writes the kind 30063 event to Zapstore's relay only. The app looks for
// it on its own relays too, so this reads it back and sends it there,
// unchanged: it is already signed, and no key is needed.
//
// Nothing here is read from a second list. The relays are `DEFAULT_RELAYS` of
// rust/src/config.rs, the publisher is `pubkey` of zapstore.yaml, and the app
// id is `APP_ID` of rust/src/nostr/app_update.rs.
//
// Never fails a release: the app also reads Zapstore's relay. Whatever goes
// wrong is a `::warning::` and exit 0. Needs Node 22 (global WebSocket), no
// packages.

import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const KIND_RELEASE = 30063;
const SOURCE_RELAY = 'wss://relay.zapstore.dev';
const ANSWER_TIMEOUT_MS = 10_000;
// The event was published a moment ago: give the relay a few tries.
const READ_ATTEMPTS = 5;
const READ_PAUSE_MS = 3_000;

const root = join(dirname(fileURLToPath(import.meta.url)), '..', '..');
const read = (path) => readFileSync(join(root, path), 'utf8');

const warn = (message) => console.log(`::warning::${message}`);

/** The relays the app ships with. */
export function defaultRelays(configSource) {
  const block = /pub const DEFAULT_RELAYS: &\[&str\] = &\[([^\]]*)\]/.exec(
    configSource,
  );
  if (!block) throw new Error('DEFAULT_RELAYS not found in rust/src/config.rs');
  return [...block[1].matchAll(/"(wss?:\/\/[^"]+)"/g)].map((m) => m[1]);
}

/** The app id the release event's `i` and `d` tags carry. */
export function appId(readerSource) {
  const found = /pub const APP_ID: &str = "([^"]+)"/.exec(readerSource);
  if (!found) throw new Error('APP_ID not found in rust/src/nostr/app_update.rs');
  return found[1];
}

/** The publisher's key, hex, from the `npub` zapstore.yaml names. */
export function publisherHex(listingSource) {
  const found = /^pubkey:\s*(npub1[a-z0-9]+)\s*$/m.exec(listingSource);
  if (!found) throw new Error('pubkey not found in zapstore.yaml');
  return npubToHex(found[1]);
}

/** Bech32 data of an `npub`, as hex. The checksum is the relay's to mind. */
export function npubToHex(npub) {
  const charset = 'qpzry9x8gf2tvdw0s3jn54khce6mua7l';
  const data = [...npub.slice(npub.lastIndexOf('1') + 1)].map((c) => {
    const value = charset.indexOf(c);
    if (value < 0) throw new Error(`not bech32: ${npub}`);
    return value;
  });
  let acc = 0;
  let bits = 0;
  const bytes = [];
  for (const value of data.slice(0, -6)) {
    acc = (acc << 5) | value;
    bits += 5;
    while (bits >= 8) {
      bits -= 8;
      bytes.push((acc >> bits) & 0xff);
    }
  }
  if (bytes.length !== 32) throw new Error(`not a public key: ${npub}`);
  return bytes.map((b) => b.toString(16).padStart(2, '0')).join('');
}

/** The filter that names one release of this app. */
export function releaseFilter({ publisher, app, version }) {
  return {
    kinds: [KIND_RELEASE],
    authors: [publisher],
    '#d': [`${app}@${version}`],
    limit: 1,
  };
}

/** One request to `relay`, answered by `onMessage` returning a value. */
function exchange(relay, request, onMessage) {
  return new Promise((resolve, reject) => {
    const socket = new WebSocket(relay);
    const timer = setTimeout(() => {
      socket.close();
      reject(new Error('no answer in time'));
    }, ANSWER_TIMEOUT_MS);
    const settle = (settler, value) => {
      clearTimeout(timer);
      socket.close();
      settler(value);
    };
    socket.addEventListener('open', () => socket.send(JSON.stringify(request)));
    socket.addEventListener('error', () =>
      settle(reject, new Error('connection failed')),
    );
    socket.addEventListener('message', (message) => {
      let frame;
      try {
        frame = JSON.parse(message.data);
      } catch {
        return;
      }
      // A relay message is an array; anything else is not an answer.
      if (!Array.isArray(frame)) return;
      let answer;
      try {
        answer = onMessage(frame);
      } catch (error) {
        // Thrown from a listener it would end the process, and the relays
        // still to try with it.
        settle(reject, error);
        return;
      }
      if (answer !== undefined) settle(resolve, answer);
    });
  });
}

/** The release event on `relay`, or null when it holds none. */
async function fetchRelease(relay, filter) {
  let event = null;
  return exchange(relay, ['REQ', 'release', filter], (frame) => {
    if (frame[0] === 'EVENT') event = frame[2];
    if (frame[0] === 'EOSE' || frame[0] === 'CLOSED') return event;
    return undefined;
  });
}

/** Send `event` to `relay`: `{ accepted, reason }` as the relay answers. */
async function publish(relay, event) {
  return exchange(relay, ['EVENT', event], (frame) => {
    if (frame[0] === 'OK' && frame[1] === event.id) {
      return { accepted: frame[2] === true, reason: frame[3] ?? '' };
    }
    return undefined;
  });
}

const pause = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

async function main(tag) {
  const version = /^v(\d+\.\d+\.\d+)$/.exec(tag ?? '')?.[1];
  if (!version) {
    warn(`"${tag}" is not a release tag (vX.Y.Z): nothing copied.`);
    return;
  }
  const filter = releaseFilter({
    publisher: publisherHex(read('zapstore.yaml')),
    app: appId(read('rust/src/nostr/app_update.rs')),
    version,
  });

  let event = null;
  for (let attempt = 1; attempt <= READ_ATTEMPTS && !event; attempt++) {
    try {
      event = await fetchRelease(SOURCE_RELAY, filter);
    } catch (e) {
      console.log(`${SOURCE_RELAY}: ${e.message} (attempt ${attempt})`);
    }
    if (!event && attempt < READ_ATTEMPTS) await pause(READ_PAUSE_MS);
  }
  if (!event) {
    warn(
      `${SOURCE_RELAY} has no release event for ${tag}: nothing copied. ` +
        'The app shows no update notice for this release.',
    );
    return;
  }
  console.log(`release event ${event.id} for ${tag}`);

  for (const relay of defaultRelays(read('rust/src/config.rs'))) {
    try {
      const { accepted, reason } = await publish(relay, event);
      if (accepted) {
        console.log(`✓ ${relay}`);
      } else {
        warn(`${relay} refused the release event: ${reason}`);
      }
    } catch (e) {
      warn(`${relay}: ${e.message}`);
    }
  }
}

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  main(process.argv[2]).catch((e) => {
    warn(`copying the release event failed: ${e.message}`);
  });
}
