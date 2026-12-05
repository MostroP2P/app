import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/core/services/identity_service.dart'
    show IdentityNotSaved;
import 'package:mostro/features/migration/services/forget_account.dart';

void main() {
  group('ForgetAccount', () {
    test(
      'replaces the account, then forgets its state and its reminder',
      () async {
        // Arrange
        final log = <String>[];
        final forget = ForgetAccount(
          replaceIdentity: () async => log.add('replace'),
          forgetPrevious: () async => log.add('forget'),
          silenceBackupReminder: () async => log.add('silence'),
        );

        // Act
        await forget.run();

        // Assert
        expect(log, ['replace', 'forget', 'silence']);
      },
    );

    test('a refused replacement keeps everything as it was', () async {
      final log = <String>[];
      final forget = ForgetAccount(
        replaceIdentity: () async => throw Exception('WipeNotRecorded'),
        forgetPrevious: () async => log.add('forget'),
        silenceBackupReminder: () async => log.add('silence'),
      );

      await expectLater(forget.run(), throwsException);

      expect(log, isEmpty);
    });

    test('a replacement storage did not take still forgets the old '
        "account's state, and says so", () async {
      final log = <String>[];
      final forget = ForgetAccount(
        replaceIdentity:
            () async => throw IdentityNotSaved(Exception('secure storage')),
        forgetPrevious: () async => log.add('forget'),
        silenceBackupReminder: () async => log.add('silence'),
      );

      await expectLater(forget.run(), throwsA(isA<IdentityNotSaved>()));

      expect(log, ['forget']);
    });

    test(
      'a reminder that cannot be silenced does not undo the forgetting',
      () async {
        final forget = ForgetAccount(
          replaceIdentity: () async {},
          forgetPrevious: () async {},
          silenceBackupReminder: () async => throw Exception('prefs'),
        );

        await expectLater(forget.run(), completes);
      },
    );
  });
}
