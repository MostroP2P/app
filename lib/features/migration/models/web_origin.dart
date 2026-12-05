/// The two addresses of the web app while it moves to its own origin (#958).
library;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The host the web app is leaving: `https://mostro.network/app/`, an origin
/// shared with every other site the project publishes there.
const oldWebHost = 'mostro.network';

/// Where the import screen of the new address is, with nothing in the link
/// but the route: never the words, nor any account data.
final Uri newAddressMigrateUrl = Uri.parse(
  'https://app.mostro.network/#/migrate',
);

/// Whether [base] is the page's address on the old origin.
bool isOldWebOrigin(Uri base) => base.host == oldWebHost;

/// Whether this bundle runs on the old address. One bundle serves both
/// addresses; what it shows here is decided by where it was loaded from.
final onOldWebOriginProvider = Provider<bool>(
  (ref) => kIsWeb && isOldWebOrigin(Uri.base),
);
