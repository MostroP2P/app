import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The channel `MainActivity.kt` answers on.
const installSourceChannel = MethodChannel(
  'foundation.mostro.app/install_source',
);

/// Zapstore's package name, as Android records it for an app it installed.
const zapstorePackage = 'dev.zapstore.app';

/// The package of the app that installed this one — a store — or null: an
/// APK the user opened, a platform other than Android, or an answer that did
/// not come. The update notice uses it to offer that store first, so a
/// missing answer only costs the ordering of two links.
Future<String?> installerPackage() async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return null;
  try {
    return await installSourceChannel.invokeMethod<String>('installerPackage');
  } catch (e) {
    debugPrint('[install-source] not available: $e');
    return null;
  }
}
