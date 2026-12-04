import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:mostro/src/rust/api/identity.dart' as identity_api;
import 'package:mostro/src/rust/api/types.dart' show FundsAtRisk;

/// What the current identity still holds, as Account asks before replacing
/// it; the guided move reads it the same way (#958). A test replaces it.
final moveFundsAtRiskProvider = Provider<Future<List<FundsAtRisk>> Function()>(
  (ref) => identity_api.fundsAtRisk,
);

/// Opens the new address in a new tab; whether the browser took it.
final openNewAddressProvider = Provider<Future<bool> Function(Uri url)>(
  (ref) => (url) => launchUrl(url, webOnlyWindowName: '_blank'),
);
