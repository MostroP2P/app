import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/date_settings.dart';
import 'package:mostro/core/settings_palette.dart';
import 'package:mostro/features/device_clock/providers/device_clock_provider.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/redesign_app_bar.dart';
import 'package:mostro/src/rust/api/device_clock.dart';

const _cardRadius = BorderRadius.all(Radius.circular(18));

/// The most of the book's height the card may take (DS-SPC-5).
const double _maxBookShare = 1 / 3;

/// What the book's app bar, tabs and filter row need at 1x text. They grow
/// with the text, and on a short screen they leave less than the share.
const double _bookHeaderHeight = 160;

/// The height from which the links stay in place under a message that
/// scrolls: the card's own space and three rows of links, a title line aside.
/// Under it the whole card scrolls, or the message would have no room.
const double _pinnedLinksHeight = 190;
const double _titleLineHeight = 20;

/// The least the card is given, and the least the list keeps beside it.
const double _minCardHeight = 96;
const double _minListHeight = 120;

/// The order book's word about the device clock (specs/008-device-clock).
///
/// Two notices that must not be mistaken for each other: an amber one when
/// the clock is wrong, which stays until it is right, and a neutral one when
/// the clock could not be checked, which can be closed. Links rather than a
/// filled button: creating an order stays the screen's one primary action
/// (DS-CMP-3).
///
/// Unlike the book's other cards it is never left out for lack of room. It
/// takes at most [_maxBookShare] of [bookHeight], or what the header leaves,
/// and scrolls inside that.
class DeviceClockCard extends ConsumerWidget {
  const DeviceClockCard({super.key, required this.bookHeight});

  /// The height of the book the card sits in, header and list together.
  final double bookHeight;

  /// The height to lay the book out in while the card shows: [available], or
  /// more when the header leaves the card no room. The book then scrolls, so
  /// the notice is never out of reach (DS-SPC-5).
  static double bookHeightFor(BuildContext context, double available) {
    final header = MediaQuery.textScalerOf(context).scale(_bookHeaderHeight);
    return available - header >= _minCardHeight
        ? available
        : header + _minCardHeight + _minListHeight;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clock = ref.watch(deviceClockProvider);
    final notice = clock.notice;
    if (notice == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final book = OrderBookPalette.of(context);
    final warn = SettingsPalette.of(context);
    final notifier = ref.read(deviceClockProvider.notifier);
    final offset = notice is DeviceClock_Off ? notice.offsetSecs : null;
    final wrong = offset != null;

    final scaler = MediaQuery.textScalerOf(context);
    final header = scaler.scale(_bookHeaderHeight);
    final room = math.min(bookHeight * _maxBookShare, bookHeight - header);

    final pinned = room >= _pinnedLinksHeight + scaler.scale(_titleLineHeight);

    final message = _Message(
      icon: wrong ? Icons.warning_amber_rounded : Icons.schedule_rounded,
      ink: wrong ? warn.warnInk : book.textSecondary,
      title:
          wrong
              ? deviceClockTitle(l10n, offset)
              : l10n.deviceClockUnverifiedTitle,
      titleInk: wrong ? warn.warnInk : book.textPrimary,
      body: wrong ? l10n.deviceClockWrongBody : l10n.deviceClockUnverifiedBody,
    );
    final content = Padding(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (pinned)
            Flexible(child: SingleChildScrollView(child: message))
          else
            message,
          Wrap(
            alignment: WrapAlignment.end,
            spacing: 8,
            children: [
              if (!wrong)
                _CardLink(
                  label: l10n.closeButtonLabel,
                  color: book.textSecondary,
                  onPressed: notifier.dismiss,
                ),
              _CardLink(
                label: l10n.retry,
                color: book.limeText,
                onPressed: clock.checking ? null : notifier.check,
              ),
              if (canOpenDateSettings)
                _CardLink(
                  label: l10n.deviceClockOpenSettings,
                  color: book.limeText,
                  onPressed: openDateSettings,
                ),
            ],
          ),
        ],
      ),
    );

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: room),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          redesignSidePadding,
          0,
          redesignSidePadding,
          12,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: book.surface,
            borderRadius: _cardRadius,
            border: Border.all(color: wrong ? warn.warnBorder : book.border),
          ),
          child: pinned ? content : SingleChildScrollView(child: content),
        ),
      ),
    );
  }
}

/// "Your device clock is 3 min ahead", in the largest unit that fits.
@visibleForTesting
String deviceClockTitle(AppLocalizations l10n, int offsetSecs) {
  final seconds = offsetSecs.abs();
  final minutes = (seconds / 60).round();
  final hours = (seconds / 3600).round();
  final amount =
      seconds < 60
          ? l10n.aboutSecondsShort(seconds)
          : minutes < 60
          ? l10n.deviceClockMinutes(minutes)
          : hours < 48
          ? l10n.durationHours(hours)
          : l10n.aboutDaysValue((seconds / 86400).round());
  return offsetSecs > 0
      ? l10n.deviceClockAheadTitle(amount)
      : l10n.deviceClockBehindTitle(amount);
}

/// The card's icon, title and body, read out when it appears (DS-A11Y-2).
class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.ink,
    required this.title,
    required this.titleInk,
    required this.body,
  });

  final IconData icon;
  final Color ink;
  final String title;
  final Color titleInk;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: ink),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: titleInk,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.45,
                    color: OrderBookPalette.of(context).textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A text action of the card, padded out to a 48-dp target (DS-CMP-6).
class _CardLink extends StatelessWidget {
  const _CardLink({
    required this.label,
    required this.color,
    required this.onPressed,
  });

  final String label;
  final Color color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color,
        minimumSize: const Size(48, 48),
      ),
      // Styled here: a button's own `textStyle` replaces the theme's, and the
      // interface font with it.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          label,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
