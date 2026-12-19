import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:mostro/l10n/app_localizations.dart';

/// Opens [url] in the external browser. With no app to hand it to, the link
/// is offered on a snackbar instead, with a copy action.
Future<void> openExternalLink(BuildContext context, String url) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  var launched = false;
  try {
    launched = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
  } catch (_) {
    // A platform without a browser throws instead of returning false; both
    // land on the same fallback below.
    launched = false;
  }
  if (launched) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(url),
        action: SnackBarAction(
          label: l10n.copyButtonLabel,
          onPressed: () {
            Clipboard.setData(ClipboardData(text: url));
            messenger.showSnackBar(
              SnackBar(
                content: Text(l10n.linkCopiedToClipboard),
                duration: const Duration(seconds: 2),
              ),
            );
          },
        ),
      ),
    );
}
