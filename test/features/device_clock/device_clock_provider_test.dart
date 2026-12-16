import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/features/device_clock/providers/device_clock_provider.dart';
import 'package:mostro/src/rust/api/device_clock.dart';

const _inSync = DeviceClock.inSync();
const _ahead = DeviceClock.off(offsetSecs: 60);
const _unverified = DeviceClock.unverified();

/// A notifier whose checks answer [answers] in order.
DeviceClockNotifier _answering(List<DeviceClock> answers) {
  final left = [...answers];
  return DeviceClockNotifier(measure: () async => left.removeAt(0));
}

void main() {
  test('nothing is said before the first answer', () {
    expect(_answering([]).state.notice, isNull);
  });

  test(
    'a right clock, or a platform that cannot tell, has no notice',
    () async {
      for (final quiet in const [_inSync, DeviceClock.unsupported()]) {
        final clock = _answering([quiet]);
        await clock.check();
        expect(clock.state.notice, isNull, reason: '$quiet');
      }
    },
  );

  test('a wrong clock has a notice until a check finds it right', () async {
    final clock = _answering([_ahead, _inSync]);

    await clock.check();
    expect(clock.state.notice, _ahead);

    await clock.check();
    expect(clock.state.notice, isNull);
  });

  test('closing does not silence a wrong clock', () async {
    final clock = _answering([_ahead]);
    await clock.check();

    clock.dismiss();

    expect(clock.state.notice, _ahead);
  });

  test('no answer has a notice of its own, which can be closed', () async {
    final clock = _answering([_unverified, _unverified, _ahead]);
    await clock.check();
    expect(clock.state.notice, _unverified);

    clock.dismiss();
    await clock.check();
    expect(clock.state.notice, isNull, reason: 'closed for this run');

    await clock.check();
    expect(clock.state.notice, _ahead, reason: 'a wrong clock still shows');
  });

  test('a check that throws is a check without an answer', () async {
    final clock = DeviceClockNotifier(
      measure: () async => throw StateError('bridge'),
    );
    await clock.check();

    expect(clock.state.notice, _unverified);
    expect(clock.state.checking, isFalse);
  });

  test('no answer does not withdraw a clock known to be wrong', () async {
    final clock = _answering([_ahead, _unverified]);
    await clock.check();
    await clock.check();

    expect(clock.state.notice, _ahead);
  });

  test(
    'the relays coming back repeat only a check without an answer',
    () async {
      final clock = _answering([_ahead, _unverified, _inSync]);
      await clock.check();
      await clock.onOnline();
      expect(clock.state.notice, _ahead, reason: 'answered: not repeated');

      await clock.check();
      await clock.onOnline();
      expect(clock.state.notice, isNull);
    },
  );

  test(
    'a check asked for while one runs measures once more after it',
    () async {
      final first = Completer<DeviceClock>();
      final answers = [first.future, Future.value(_inSync)];
      final clock = DeviceClockNotifier(measure: () => answers.removeAt(0));

      final running = clock.check();
      expect(clock.state.checking, isTrue);
      // Two resumes while the first check waits are one more check, not two.
      unawaited(clock.check());
      unawaited(clock.check());
      first.complete(_ahead);
      await running;

      expect(clock.state.found, _inSync);
      expect(clock.state.checking, isFalse);
      expect(answers, isEmpty);
    },
  );
}
