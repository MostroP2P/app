import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/core/date_settings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    messenger.setMockMethodCallHandler(dateSettingsChannel, null);
  });

  test('Android is asked for its date and time page', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final calls = <String>[];
    messenger.setMockMethodCallHandler(dateSettingsChannel, (call) async {
      calls.add(call.method);
      return null;
    });

    expect(canOpenDateSettings, isTrue);
    await openDateSettings();

    expect(calls, ['open']);
  });

  test('a page that does not open is no error', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    messenger.setMockMethodCallHandler(
      dateSettingsChannel,
      (_) async => throw PlatformException(code: 'unavailable'),
    );

    await expectLater(openDateSettings(), completes);
  });

  test('other platforms are never asked', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    var asked = false;
    messenger.setMockMethodCallHandler(dateSettingsChannel, (_) async {
      asked = true;
      return null;
    });

    expect(canOpenDateSettings, isFalse);
    await openDateSettings();

    expect(asked, isFalse);
  });
}
