import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/core/install_source.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    messenger.setMockMethodCallHandler(installSourceChannel, null);
  });

  test('Android answers with the package that installed the app', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    messenger.setMockMethodCallHandler(
      installSourceChannel,
      (call) async => call.method == 'installerPackage' ? zapstorePackage : null,
    );

    expect(await installerPackage(), zapstorePackage);
  });

  test('an APK the user opened has no installer', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    messenger.setMockMethodCallHandler(installSourceChannel, (_) async => null);

    expect(await installerPackage(), isNull);
  });

  test('a channel that fails reads as no installer', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    messenger.setMockMethodCallHandler(
      installSourceChannel,
      (_) async => throw PlatformException(code: 'unavailable'),
    );

    expect(await installerPackage(), isNull);
  });

  test('other platforms are never asked', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    var asked = false;
    messenger.setMockMethodCallHandler(installSourceChannel, (_) async {
      asked = true;
      return zapstorePackage;
    });

    expect(await installerPackage(), isNull);
    expect(asked, isFalse);
  });
}
