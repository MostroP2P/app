import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/settings_palette.dart';
import 'package:mostro/shared/widgets/redesign_app_bar.dart';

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

/// A notice in the order book's fixed header: amber when [warning], neutral
/// otherwise.
///
/// Links rather than a filled button: creating an order stays the screen's
/// one primary action (DS-CMP-3).
///
/// Unlike the book's other cards it is never left out for lack of room. It
/// takes at most [_maxBookShare] of [bookHeight], or what the header leaves,
/// and scrolls inside that.
class BookNoticeCard extends StatelessWidget {
  const BookNoticeCard({
    super.key,
    required this.bookHeight,
    required this.icon,
    required this.title,
    required this.body,
    required this.links,
    this.warning = false,
  });

  /// The height of the book the card sits in, header and list together.
  final double bookHeight;
  final IconData icon;
  final String title;
  final String body;
  final List<BookNoticeLink> links;
  final bool warning;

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
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final warn = SettingsPalette.of(context);

    final scaler = MediaQuery.textScalerOf(context);
    final header = scaler.scale(_bookHeaderHeight);
    final room = math.min(bookHeight * _maxBookShare, bookHeight - header);

    final pinned = room >= _pinnedLinksHeight + scaler.scale(_titleLineHeight);

    final message = _Message(
      icon: icon,
      ink: warning ? warn.warnInk : book.textSecondary,
      title: title,
      titleInk: warning ? warn.warnInk : book.textPrimary,
      body: body,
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
          Wrap(alignment: WrapAlignment.end, spacing: 8, children: links),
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
            border: Border.all(color: warning ? warn.warnBorder : book.border),
          ),
          child: pinned ? content : SingleChildScrollView(child: content),
        ),
      ),
    );
  }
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
class BookNoticeLink extends StatelessWidget {
  const BookNoticeLink({
    super.key,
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
