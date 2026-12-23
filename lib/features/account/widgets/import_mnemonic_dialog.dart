import 'package:flutter/material.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/backup_palette.dart';
import 'package:mostro/core/services/identity_service.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/mostro_modal.dart';

/// What to tell the user when the core refused an identity swap for a
/// reason that is neither a bad phrase nor a generation error (issue #555,
/// review of #573), or null for any other failure. The core's refusals
/// arrive as its stable markers.
String? identitySwapRefusalMessage(Object error, AppLocalizations l10n) {
  // First: its text carries the refusal it wraps.
  if (error is PreviousIdentityNotReloaded) {
    return l10n.identitySwapPreviousNotReloadedMessage;
  }
  if (error is IdentityNotSaved) return l10n.identityNotSavedMessage;
  if (error is IdentityStorageRefused) {
    return l10n.identityStorageRefusedMessage;
  }
  final marker = error.toString();
  if (marker.contains('PendingWipeFailed')) {
    return l10n.pendingWipeBlockedMessage;
  }
  if (marker.contains('WipeNotRecorded')) return l10n.wipeNotRecordedMessage;
  if (marker.contains('StorageUnavailable')) {
    return l10n.identitySwapStorageUnavailableMessage;
  }
  return null;
}

/// What to tell the user about a failed import: the phrase is blamed only
/// when the core rejected it (issue #981).
String importFailureMessage(Object error, AppLocalizations l10n) =>
    identitySwapRefusalMessage(error, l10n) ??
    (error.toString().contains('invalid mnemonic')
        ? l10n.invalidMnemonicMessage
        : l10n.importFailedMessage);

// ── Import mnemonic dialog ─────────────────────────────────────────────────────

/// Self-contained dialog that owns its [TextEditingController] lifecycle,
/// preventing the controller from being disposed while the [TextField] is
/// still mounted.
class ImportMnemonicDialog extends StatefulWidget {
  const ImportMnemonicDialog({super.key, required this.onImport});

  final void Function(List<String> words) onImport;

  @override
  State<ImportMnemonicDialog> createState() => _ImportMnemonicDialogState();
}

class _ImportMnemonicDialogState extends State<ImportMnemonicDialog> {
  final _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final words =
        _controller.text
            .trim()
            .split(RegExp(r'\s+'))
            .where((w) => w.isNotEmpty)
            .toList();
    final validLength = words.length == 12 || words.length == 24;
    final validWords = words.every((w) => RegExp(r'^[a-zA-Z]+$').hasMatch(w));
    if (!validLength || !validWords) {
      setState(
        () => _error = AppLocalizations.of(context).enterValidMnemonicError,
      );
      return;
    }
    Navigator.pop(context);
    widget.onImport(words);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final book = OrderBookPalette.of(context);
    final pal = BackupPalette.of(context);
    // A pasted, multi-line value: a boxed field (DS-CMP-11).
    OutlineInputBorder box(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: width),
        );
    return MostroDialog(
      title: l10n.importMnemonicDialogTitle,
      content: TextField(
        controller: _controller,
        maxLines: 3,
        autocorrect: false,
        enableSuggestions: false,
        enableIMEPersonalizedLearning: false,
        cursorColor: book.lime,
        style: TextStyle(fontSize: 14, color: book.textStrong),
        decoration: InputDecoration(
          hintText: l10n.importMnemonicHintText,
          hintStyle: TextStyle(fontSize: 14, color: book.textTertiary),
          errorText: _error,
          errorStyle: TextStyle(fontSize: 12, color: pal.wrong),
          filled: true,
          fillColor: book.inset,
          contentPadding: const EdgeInsets.all(12),
          enabledBorder: box(book.border),
          focusedBorder: box(book.limeStroke, 1.5),
          errorBorder: box(pal.wrong),
          focusedErrorBorder: box(pal.wrong, 1.5),
        ),
        onChanged: (_) {
          if (_error != null) setState(() => _error = null);
        },
      ),
      secondary: ModalAction(
        label: l10n.cancel,
        onPressed: () => Navigator.pop(context),
      ),
      primary: ModalAction(label: l10n.importButtonLabel, onPressed: _submit),
    );
  }
}
