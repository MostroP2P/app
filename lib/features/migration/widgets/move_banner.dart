import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/features/migration/providers/move_banner_provider.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/redesign_app_bar.dart';

const _cardRadius = BorderRadius.all(Radius.circular(18));

/// The most of the book's height the whole card may take. The app bar, the
/// tabs and the filter row share the book's fixed header with it, and the
/// list needs the rest (DS-SPC-5).
const double _maxBookShare = 1 / 3;

/// Space around the card's content: the gap below the card, its border and
/// its inner padding (top 14, bottom 4).
const double _cardChrome = 12 + 2 + 14 + 4;

const double _cardSideInset = redesignSidePadding + 1 + 14;

/// A text action's padding as [_CardLink] gets it, taken at its widest (the
/// Material default at 1x text) so the estimate never comes out short.
const double _linkPadH = 12;
const double _linkPadV = 8;
const double _linkSpacing = 8;
const double _minTarget = 48;

const _titleStyle = TextStyle(fontSize: 15, fontWeight: FontWeight.w600);
const _notNowStyle = TextStyle(fontSize: 13, fontWeight: FontWeight.w500);
const _actionStyle = TextStyle(fontSize: 13, fontWeight: FontWeight.w600);

/// The order book's word about the new address, on the old one only (#958).
///
/// The same flat card as the offer to install the app: links rather than a
/// filled button, so creating an order stays the screen's one primary action
/// (DS-CMP-3), and "Not now" leaves without consequence (DS-CMP-20). It
/// comes back a day later; Settings keeps the way to the move meanwhile.
///
/// Sized against the book, not the screen: the card takes at most
/// [_maxBookShare] of [bookHeight], its message scrolling inside that and its
/// actions always whole. Where that share cannot hold the actions and a line
/// of the title, it is left out: in landscape, like the offer to install, and
/// on a short screen at large text. Leaving it out records nothing, so it is
/// back once the screen can hold it.
class MoveBanner extends ConsumerWidget {
  const MoveBanner({super.key, required this.bookHeight});

  /// The height of the book the card sits in, header and list together.
  final double bookHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(moveBannerProvider)) return const SizedBox.shrink();
    if (MediaQuery.orientationOf(context) != Orientation.portrait) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final budget = bookHeight * _maxBookShare;
        final needed = _minimumHeight(context, l10n, constraints.maxWidth);
        if (budget < needed) return const SizedBox.shrink();
        return ConstrainedBox(
          constraints: BoxConstraints(maxHeight: budget),
          child: _Card(l10n: l10n),
        );
      },
    );
  }
}

/// The least height the card needs: its chrome, its actions laid out as the
/// card's [Wrap] would lay them, and one line of its title.
double _minimumHeight(
  BuildContext context,
  AppLocalizations l10n,
  double width,
) {
  final scaler = MediaQuery.textScalerOf(context);
  final direction = Directionality.of(context);
  final inner = width - 2 * _cardSideInset;
  if (inner <= 0) return double.infinity;
  Size measure(String text, TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textScaler: scaler,
      textDirection: direction,
    )..layout(maxWidth: (inner - 2 * _linkPadH).clamp(1, double.infinity));
    final size = Size(
      painter.width + 2 * _linkPadH,
      (painter.height + 2 * _linkPadV).clamp(_minTarget, double.infinity),
    );
    painter.dispose();
    return size;
  }

  final notNow = measure(l10n.moveBannerNotNow, _notNowStyle);
  final action = measure(l10n.moveBannerAction, _actionStyle);
  final oneRow = notNow.width + _linkSpacing + action.width <= inner;
  final actions =
      oneRow
          ? (notNow.height > action.height ? notNow.height : action.height)
          : notNow.height + action.height;
  final title = TextPainter(
    text: TextSpan(text: l10n.moveBannerTitle, style: _titleStyle),
    textScaler: scaler,
    textDirection: direction,
    maxLines: 1,
  )..layout();
  final titleLine = title.height;
  title.dispose();
  return _cardChrome + actions + titleLine;
}

/// The card itself: the message scrolls within whatever height the card is
/// given, and the actions below it stay whole.
class _Card extends ConsumerWidget {
  const _Card({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final book = OrderBookPalette.of(context);
    return Padding(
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
          border: Border.all(color: book.border),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Flexible(
                child: SingleChildScrollView(
                  child: _Message(
                    title: l10n.moveBannerTitle,
                    body: l10n.moveBannerBody,
                  ),
                ),
              ),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: _linkSpacing,
                children: [
                  _CardLink(
                    label: l10n.moveBannerNotNow,
                    color: book.textSecondary,
                    style: _notNowStyle,
                    onPressed:
                        () => ref.read(moveBannerProvider.notifier).snooze(),
                  ),
                  _CardLink(
                    label: l10n.moveBannerAction,
                    color: book.limeText,
                    style: _actionStyle,
                    onPressed: () => context.push(AppRoute.moveAccount),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The card's icon, title and body.
class _Message extends StatelessWidget {
  const _Message({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.move_up_rounded, size: 20, color: book.limeIcon),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: _titleStyle.copyWith(color: book.textPrimary)),
              const SizedBox(height: 4),
              Text(
                body,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: book.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// A text action of the card, padded out to a 48-dp target (DS-CMP-6).
class _CardLink extends StatelessWidget {
  const _CardLink({
    required this.label,
    required this.color,
    required this.style,
    required this.onPressed,
  });

  final String label;
  final Color color;
  final TextStyle style;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color,
        minimumSize: const Size(_minTarget, _minTarget),
        textStyle: style,
      ),
      child: Text(label),
    );
  }
}
