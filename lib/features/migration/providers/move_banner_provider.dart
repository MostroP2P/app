import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mostro/features/migration/models/web_origin.dart';

/// SharedPreferences key: until when "Not now" hides the move banner, in
/// milliseconds since the epoch. Device-scoped: it is about this browser.
const kMoveBannerSnoozedUntilKey = 'moveBannerSnoozedUntil';

/// How long "Not now" hides the banner. It comes back: trading is never
/// blocked, and the move is never forgotten either (#958).
const moveBannerSnooze = Duration(hours: 24);

/// Whether the order book shows the banner about the new address: only on
/// the old address, and not while "Not now" holds.
final moveBannerProvider = StateNotifierProvider<MoveBannerNotifier, bool>(
  (ref) => MoveBannerNotifier(onOldOrigin: ref.watch(onOldWebOriginProvider)),
);

class MoveBannerNotifier extends StateNotifier<bool> {
  MoveBannerNotifier({
    required bool onOldOrigin,
    @visibleForTesting DateTime Function()? clock,
    @visibleForTesting Future<SharedPreferences> Function()? prefs,
  }) : _onOldOrigin = onOldOrigin,
       _clock = clock ?? DateTime.now,
       _prefs = prefs ?? SharedPreferences.getInstance,
       super(false) {
    if (onOldOrigin) _load();
  }

  final bool _onOldOrigin;
  final DateTime Function() _clock;
  final Future<SharedPreferences> Function() _prefs;

  /// Brings the banner back when "Not now" runs out, in a tab or installed
  /// app that stays open longer than that.
  Timer? _snoozeEnd;

  void _showAfter(Duration wait) {
    _snoozeEnd?.cancel();
    _snoozeEnd = Timer(wait, () {
      if (mounted) state = true;
    });
  }

  Future<void> _load() async {
    try {
      final prefs = await _prefs();
      final until = prefs.getInt(kMoveBannerSnoozedUntilKey) ?? 0;
      final left = until - _clock().millisecondsSinceEpoch;
      if (!mounted) return;
      state = left <= 0;
      if (left > 0) _showAfter(Duration(milliseconds: left));
    } catch (e) {
      // Shown rather than lost: the move matters more than a dismissal.
      debugPrint('[migrate] banner snooze unreadable: $e');
      if (mounted) state = true;
    }
  }

  /// "Not now": hidden at once, back after [moveBannerSnooze].
  Future<void> snooze() async {
    if (!_onOldOrigin) return;
    state = false;
    _showAfter(moveBannerSnooze);
    try {
      final prefs = await _prefs();
      await prefs.setInt(
        kMoveBannerSnoozedUntilKey,
        _clock().add(moveBannerSnooze).millisecondsSinceEpoch,
      );
    } catch (e) {
      debugPrint('[migrate] banner snooze not saved: $e');
    }
  }

  @override
  void dispose() {
    _snoozeEnd?.cancel();
    super.dispose();
  }
}
