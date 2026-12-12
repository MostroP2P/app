import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The channel `MainActivity.kt` answers on.
const dateSettingsChannel = MethodChannel(
  'foundation.mostro.app/date_settings',
);

/// Whether this platform has a date and time page the app can open.
bool get canOpenDateSettings =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

/// Opens the system's date and time page. The notice that offers it says what
/// to change there, so a page that does not open loses a shortcut only.
Future<void> openDateSettings() async {
  if (!canOpenDateSettings) return;
  try {
    await dateSettingsChannel.invokeMethod<void>('open');
  } catch (e) {
    debugPrint('[date-settings] not opened: $e');
  }
}
