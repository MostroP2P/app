import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/date_settings.dart';
import 'package:mostro/features/device_clock/providers/device_clock_provider.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/book_notice_card.dart';
import 'package:mostro/src/rust/api/device_clock.dart';

/// The order book's word about the device clock (specs/008-device-clock).
///
/// Two notices that must not be mistaken for each other: an amber one when
/// the clock is wrong, which stays until it is right, and a neutral one when
/// the clock could not be checked, which can be closed.
class DeviceClockCard extends ConsumerWidget {
  const DeviceClockCard({super.key, required this.bookHeight});

  /// The height of the book the card sits in, header and list together.
  final double bookHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clock = ref.watch(deviceClockProvider);
    final notice = clock.notice;
    if (notice == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final book = OrderBookPalette.of(context);
    final notifier = ref.read(deviceClockProvider.notifier);
    final offset = notice is DeviceClock_Off ? notice.offsetSecs : null;
    final wrong = offset != null;

    return BookNoticeCard(
      bookHeight: bookHeight,
      warning: wrong,
      icon: wrong ? Icons.warning_amber_rounded : Icons.schedule_rounded,
      title:
          wrong
              ? deviceClockTitle(l10n, offset)
              : l10n.deviceClockUnverifiedTitle,
      body: wrong ? l10n.deviceClockWrongBody : l10n.deviceClockUnverifiedBody,
      links: [
        if (!wrong)
          BookNoticeLink(
            label: l10n.closeButtonLabel,
            color: book.textSecondary,
            onPressed: notifier.dismiss,
          ),
        BookNoticeLink(
          label: l10n.retry,
          color: book.limeText,
          onPressed: clock.checking ? null : notifier.check,
        ),
        if (canOpenDateSettings)
          BookNoticeLink(
            label: l10n.deviceClockOpenSettings,
            color: book.limeText,
            onPressed: openDateSettings,
          ),
      ],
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
