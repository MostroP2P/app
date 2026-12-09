import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:mostro/features/app_update/update_links.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/mostro_modal.dart';
import 'package:mostro/src/rust/api/app_update.dart';

/// Opens an address outside the app; false when nothing could open it.
typedef UpdateLinkOpener = Future<bool> Function(Uri url);

Future<bool> _openOutside(Uri url) async {
  try {
    return await launchUrl(url, mode: LaunchMode.externalApplication);
  } catch (_) {
    // A platform without a browser throws instead of returning false.
    return false;
  }
}

/// The dialog the update banner opens (specs/007-update-notice §5): where to
/// get [update] from, the place suggested for this install first. The
/// release page on GitHub is always one of them.
Future<void> showUpdateDialog({
  required BuildContext context,
  required AvailableUpdate update,
  required String? installer,
  UpdateLinkOpener open = _openOutside,
}) {
  final links = updateLinksFor(
    version: update.version,
    abi: update.androidAbi,
    installer: installer,
  );
  final messenger = ScaffoldMessenger.of(context);

  return showMostroDialog<void>(
    context: context,
    builder: (dialogContext) {
      final l10n = AppLocalizations.of(dialogContext);

      Future<void> follow(UpdateLink link) async {
        Navigator.of(dialogContext).pop();
        if (await open(link.url)) return;
        messenger.showSnackBar(
          SnackBar(
            content: Text(l10n.updateLinkFailed),
            duration: const Duration(seconds: 2),
          ),
        );
      }

      String labelOf(UpdateLink link) => switch (link.source) {
        UpdateSource.zapstore => l10n.updateOpenZapstore,
        UpdateSource.apk => l10n.updateDownloadApk,
        UpdateSource.releasePage => l10n.updateOpenReleasePage,
      };

      return MostroDialog(
        icon: Icons.system_update_alt_rounded,
        title: l10n.updateDialogTitle(update.version),
        body: l10n.updateDialogBody(update.installed),
        primary: ModalAction(
          label: labelOf(links.primary),
          onPressed: () => follow(links.primary),
          automationId: 'update-${links.primary.source.name}',
        ),
        secondary: ModalAction(
          label: l10n.updateNotNow,
          onPressed: () => Navigator.of(dialogContext).pop(),
          automationId: 'update-not-now',
        ),
        links: [
          for (final link in links.others)
            ModalLink(
              label: labelOf(link),
              onPressed: () => follow(link),
              automationId: 'update-${link.source.name}',
            ),
        ],
      );
    },
  );
}
