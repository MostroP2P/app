import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/features/migration/providers/move_banner_provider.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/redesign_app_bar.dart';

const _cardRadius = BorderRadius.all(Radius.circular(18));

/// The most of the screen's height the card's message may take. The actions
/// sit outside the cap: they stay whole, at any text size (DS-SPC-5).
const double _maxMessageShare = 1 / 3;

/// The order book's word about the new address, on the old one only (#958).
///
/// The same flat card as the offer to install the app: links rather than a
/// filled button, so creating an order stays the screen's one primary action
/// (DS-CMP-3), and "Not now" leaves without consequence (DS-CMP-20). It
/// comes back a day later; Settings keeps the way to the move meanwhile.
///
/// Left out in landscape, like the offer to install: the book's fixed header
/// has no room for it there. Leaving it out records nothing, so it is back
/// once the screen can hold it.
class MoveBanner extends ConsumerWidget {
  const MoveBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(moveBannerProvider)) return const SizedBox.shrink();
    if (MediaQuery.orientationOf(context) != Orientation.portrait) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context);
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
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight:
                      MediaQuery.sizeOf(context).height * _maxMessageShare,
                ),
                child: SingleChildScrollView(
                  child: _Message(
                    title: l10n.moveBannerTitle,
                    body: l10n.moveBannerBody,
                  ),
                ),
              ),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                children: [
                  _CardLink(
                    label: l10n.moveBannerNotNow,
                    color: book.textSecondary,
                    weight: FontWeight.w500,
                    onPressed:
                        () => ref.read(moveBannerProvider.notifier).snooze(),
                  ),
                  _CardLink(
                    label: l10n.moveBannerAction,
                    color: book.limeText,
                    weight: FontWeight.w600,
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
              Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: book.textPrimary,
                ),
              ),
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
    required this.weight,
    required this.onPressed,
  });

  final String label;
  final Color color;
  final FontWeight weight;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color,
        minimumSize: const Size(48, 48),
        textStyle: TextStyle(fontSize: 13, fontWeight: weight),
      ),
      child: Text(label),
    );
  }
}
