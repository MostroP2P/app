import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/core/services/identity_service.dart';
import 'package:mostro/features/migration/services/first_run_import.dart';

/// Records each step a [FirstRunImport] takes, in order.
class _Steps {
  final List<String> log = [];
  Object? importError;
  Object? backupError;
  Object? completeError;

  FirstRunImport flow() => FirstRunImport(
    importWords: (words) async {
      log.add('import ${words.length}');
      if (importError case final e?) throw e;
    },
    forgetPrevious: () async => log.add('forget'),
    restore: () async => log.add('restore'),
    markBackedUp: () async {
      log.add('backed up');
      if (backupError case final e?) throw e;
    },
    completeFirstRun: () async {
      log.add('first run complete');
      if (completeError case final e?) throw e;
    },
  );
}

final _words = List.filled(12, 'abandon');

void main() {
  group('FirstRunImport', () {
    test(
      'replaces the fresh identity, restores, then ends the first run',
      () async {
        // Arrange
        final steps = _Steps();

        // Act
        final result = await steps.flow().run(_words);

        // Assert
        expect(result, FirstRunImportResult.imported);
        expect(steps.log, [
          'import 12',
          // Before the restore: what it brings back belongs to the import.
          'forget',
          'restore',
          // Imported words are words the user already holds: no reminder.
          'backed up',
          // Last: the first run ends only on an account that is in place.
          'first run complete',
        ]);
      },
    );

    test('a refused import changes nothing else and leaves the first run '
        'open', () async {
      final steps = _Steps()..importError = Exception('InvalidMnemonic');

      await expectLater(steps.flow().run(_words), throwsException);

      expect(steps.log, ['import 12']);
    });

    // #981: the fresh identity is gone by then.
    test('words that could not be saved still leave nothing of the previous '
        'identity', () async {
      final steps = _Steps()..importError = IdentityNotSaved('x');

      await expectLater(
        steps.flow().run(_words),
        throwsA(isA<IdentityNotSaved>()),
      );

      expect(steps.log, ['import 12', 'forget']);
    });

    test('a backup-state write that fails is reported, and the first run '
        'still ends on the imported account', () async {
      final steps = _Steps()..backupError = Exception('prefs');

      final result = await steps.flow().run(_words);

      expect(result, FirstRunImportResult.backupStateNotSaved);
      expect(steps.log.last, 'first run complete');
    });

    test('a first run that cannot be marked complete is reported', () async {
      final steps = _Steps()..completeError = Exception('prefs');

      final result = await steps.flow().run(_words);

      expect(result, FirstRunImportResult.firstRunNotSaved);
    });
  });
}
