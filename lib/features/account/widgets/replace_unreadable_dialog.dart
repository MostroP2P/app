import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mostro/core/services/identity_service.dart';
import 'package:mostro/features/account/providers/identity_problem_provider.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/mostro_modal.dart';

/// Whether another identity may take the place of the stored one: yes unless
/// that one cannot be read, and then only if the user says so, since it may
/// come back at the next launch (issue #981).
Future<bool> confirmReplaceUnreadable(
  BuildContext context,
  WidgetRef ref,
) async {
  if (ref.read(identityProblemProvider) != IdentityProblem.unreadable) {
    return true;
  }
  final l10n = AppLocalizations.of(context);
  final confirmed = await showMostroDialog<bool>(
    context: context,
    builder:
        (dialogContext) => MostroDialog(
          title: l10n.replaceUnreadableIdentityTitle,
          body: l10n.replaceUnreadableIdentityBody,
          secondary: ModalAction(
            label: l10n.cancel,
            onPressed: () => Navigator.pop(dialogContext, false),
          ),
          primary: ModalAction(
            label: l10n.continueButtonLabel,
            tone: ModalTone.destructive,
            onPressed: () => Navigator.pop(dialogContext, true),
          ),
        ),
  );
  return confirmed ?? false;
}
