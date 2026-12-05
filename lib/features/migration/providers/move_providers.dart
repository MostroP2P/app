import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:mostro/src/rust/api/bond.dart' as bond_api;
import 'package:mostro/src/rust/api/identity.dart' as identity_api;
import 'package:mostro/src/rust/api/types.dart' show FundsAtRisk;

/// What the current identity still holds, as Account asks before replacing
/// it; the guided move reads it the same way (#958). A test replaces it.
final moveFundsAtRiskProvider = Provider<Future<List<FundsAtRisk>> Function()>(
  (ref) => identity_api.fundsAtRisk,
);

/// Starts listening for payout-claim changes; completes once the core holds
/// the listener (#958). The core's claim stream is broadcast, so a change sent
/// before that is never seen: the move reads what is at risk only after this
/// completes. One event per change. A test replaces it.
final moveClaimUpdatesProvider = Provider<Future<Stream<Object?>> Function()>(
  (ref) => () async {
    final claims = await bond_api.onBondClaimUpdated();
    Stream<Object?> changes() async* {
      while (true) {
        yield await claims.next();
      }
    }

    return changes();
  },
);

/// Opens the new address in a new tab; whether the browser took it.
final openNewAddressProvider = Provider<Future<bool> Function(Uri url)>(
  (ref) => (url) => launchUrl(url, webOnlyWindowName: '_blank'),
);
