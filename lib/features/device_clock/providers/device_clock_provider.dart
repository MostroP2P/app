import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mostro/core/lifecycle/app_lifecycle_service.dart';
import 'package:mostro/core/test_environment.dart';
import 'package:mostro/shared/providers/connection_state_provider.dart';
import 'package:mostro/src/rust/api/device_clock.dart';
import 'package:mostro/src/rust/api/types.dart' show ConnectionState;

/// What is known about the device clock, and what the user did about it.
@immutable
class DeviceClockState {
  const DeviceClockState({
    this.found,
    this.checking = false,
    this.dismissed = false,
  });

  /// The last answer worth keeping; null until the first check ends.
  final DeviceClock? found;
  final bool checking;

  /// The user closed the "could not check" notice in this run of the app.
  final bool dismissed;

  /// The answer to show a notice for, or null. A wrong clock cannot be
  /// closed: the node ignores the user's actions for as long as it lasts.
  DeviceClock? get notice => switch (found) {
    DeviceClock_Off() => found,
    DeviceClock_Unverified() when !dismissed => found,
    _ => null,
  };

  DeviceClockState copyWith({
    DeviceClock? found,
    bool? checking,
    bool? dismissed,
  }) => DeviceClockState(
    found: found ?? this.found,
    checking: checking ?? this.checking,
    dismissed: dismissed ?? this.dismissed,
  );
}

/// Whether the device clock is right (specs/008-device-clock). Rust measures
/// and decides; this holds the answer. About the device, not the user: an
/// identity change leaves it alone.
final deviceClockProvider =
    StateNotifierProvider<DeviceClockNotifier, DeviceClockState>(
      (ref) => DeviceClockNotifier(),
    );

class DeviceClockNotifier extends StateNotifier<DeviceClockState> {
  DeviceClockNotifier({
    @visibleForTesting Future<DeviceClock> Function()? measure,
  }) : _measure = measure ?? checkDeviceClock,
       super(const DeviceClockState());

  final Future<DeviceClock> Function() _measure;

  Future<void>? _running;
  bool _again = false;
  bool _unanswered = false;

  /// Measures the clock. Asked while a check runs, it measures once more
  /// after it: the clock may have been set in between.
  Future<void> check() {
    if (_running case final running?) {
      _again = true;
      return running;
    }
    return _running = _run().whenComplete(() => _running = null);
  }

  /// The relays are back: a check that got no answer can get one now.
  Future<void> onOnline() async {
    if (_unanswered) await check();
  }

  /// Closes the "could not check" notice until the next launch.
  void dismiss() => state = state.copyWith(dismissed: true);

  Future<void> _run() async {
    state = state.copyWith(checking: true);
    do {
      _again = false;
      DeviceClock answer;
      try {
        answer = await _measure();
      } catch (e) {
        debugPrint('[device-clock] check failed: $e');
        answer = const DeviceClock.unverified();
      }
      if (!mounted) return;
      _unanswered = answer is DeviceClock_Unverified;
      // No answer does not make a clock known to be wrong right again.
      final keep = _unanswered && state.found is DeviceClock_Off;
      state = state.copyWith(found: keep ? null : answer);
    } while (_again);
    state = state.copyWith(checking: false);
  }
}

/// Checks the clock at launch, after every suspension — which is when the
/// user comes back from setting it — and when the relays return after a check
/// without an answer. Not in the test environment, whose relays are plain
/// `ws://` and give no reference.
void watchDeviceClock(ProviderContainer container) {
  if (TestEnvironment.enabled) return;
  final clock = container.read(deviceClockProvider.notifier);
  unawaited(clock.check());
  AppLifecycleService(onResume: clock.check).attach();
  container.listen(connectionStateProvider, (previous, next) {
    final online = next.valueOrNull == ConnectionState.online;
    if (online && previous?.valueOrNull != ConnectionState.online) {
      unawaited(clock.onOnline());
    }
  });
}
