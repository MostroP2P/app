import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/features/migration/models/web_origin.dart';
import 'package:mostro/features/migration/providers/move_banner_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<MoveBannerNotifier> _notifier({
  required bool onOldOrigin,
  required DateTime now,
}) async {
  final notifier = MoveBannerNotifier(
    onOldOrigin: onOldOrigin,
    clock: () => now,
  );
  await Future<void>.delayed(Duration.zero);
  return notifier;
}

void main() {
  final now = DateTime(2026, 12, 4, 12);

  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('isOldWebOrigin', () {
    test('is the shared mostro.network origin only', () {
      expect(isOldWebOrigin(Uri.parse('https://mostro.network/app/')), isTrue);
      expect(isOldWebOrigin(Uri.parse('https://app.mostro.network/')), isFalse);
      expect(isOldWebOrigin(Uri.parse('http://localhost:8080/')), isFalse);
    });

    test('the new address link carries the route and nothing else', () {
      expect(
        newAddressMigrateUrl.toString(),
        'https://app.mostro.network/#/migrate',
      );
    });
  });

  group('MoveBannerNotifier', () {
    test('shows the banner on the old origin', () async {
      final notifier = await _notifier(onOldOrigin: true, now: now);

      expect(notifier.state, isTrue);
    });

    test('never shows it anywhere else', () async {
      final notifier = await _notifier(onOldOrigin: false, now: now);

      expect(notifier.state, isFalse);
    });

    test('"Not now" hides it for a day, then it comes back', () async {
      final notifier = await _notifier(onOldOrigin: true, now: now);

      await notifier.snooze();
      expect(notifier.state, isFalse);

      final later = await _notifier(
        onOldOrigin: true,
        now: now.add(const Duration(hours: 23)),
      );
      expect(later.state, isFalse);

      final nextDay = await _notifier(
        onOldOrigin: true,
        now: now.add(moveBannerSnooze),
      );
      expect(nextDay.state, isTrue);
    });
  });
}
