import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/services/identity_service.dart';
import 'package:mostro/features/account/providers/identity_problem_provider.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/book_notice_card.dart';

/// The order book's word when there is no identity to trade with because
/// secure storage failed (issue #981).
///
/// It cannot be closed, since nothing can be created or taken meanwhile, and
/// offers no retry: on Android the storage stays unreadable until the app is
/// closed. Replacing the identity is left to Account, where the warning is.
class IdentityProblemCard extends ConsumerWidget {
  const IdentityProblemCard({super.key, required this.bookHeight});

  /// The height of the book the card sits in, header and list together.
  final double bookHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final problem = ref.watch(identityProblemProvider);
    if (problem == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    return BookNoticeCard(
      bookHeight: bookHeight,
      warning: true,
      icon: Icons.warning_amber_rounded,
      title: identityProblemTitle(l10n, problem),
      body: switch (problem) {
        IdentityProblem.unreadable => l10n.identityUnreadableBody,
        IdentityProblem.notSaved => l10n.identityNotSavedBody,
      },
      links: [
        BookNoticeLink(
          label: l10n.identityProblemOpenAccount,
          color: OrderBookPalette.of(context).limeText,
          onPressed: () => context.push(AppRoute.keyManagement),
        ),
      ],
    );
  }
}

String identityProblemTitle(AppLocalizations l10n, IdentityProblem problem) =>
    switch (problem) {
      IdentityProblem.unreadable => l10n.identityUnreadableTitle,
      IdentityProblem.notSaved => l10n.identityNotSavedTitle,
    };
