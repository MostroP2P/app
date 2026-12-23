import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/services/identity_service.dart';
import 'package:mostro/features/account/widgets/import_mnemonic_dialog.dart';
import 'package:mostro/features/account/widgets/replace_unreadable_dialog.dart';
import 'package:mostro/features/migration/providers/first_run_import_provider.dart';
import 'package:mostro/features/migration/services/first_run_import.dart';
import 'package:mostro/features/order/widgets/order_detail_cards.dart'
    show OrderPrimaryButton;
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/mascot/mostro_mascot.dart';
import 'package:mostro/shared/mascot/mostro_mood.dart';
import 'package:mostro/shared/widgets/mostro_modal.dart';
import 'package:mostro/shared/widgets/redesign_app_bar.dart';

/// Import an existing account to end the first run — Route `/migrate`
/// (#958).
///
/// Where the old web address sends a user moving to `app.mostro.network`,
/// and where the walkthrough's "I already use Mostro" leads. The words go
/// through the same dialog and the same replacement as Account's import. The
/// identity the app created at startup holds nothing yet, so there is no
/// warning to give, unless this device holds one that could not be read
/// (#981). The restore follows, then Book. Someone new goes back to the
/// walkthrough.
class MigrateScreen extends ConsumerStatefulWidget {
  const MigrateScreen({super.key});

  @override
  ConsumerState<MigrateScreen> createState() => _MigrateScreenState();
}

class _MigrateScreenState extends ConsumerState<MigrateScreen> {
  /// The import is under way: it runs to its end, restore included.
  bool _importing = false;

  /// Back to the walkthrough: where the user came from, or a fresh one when
  /// a link opened this screen.
  void _startFresh() =>
      context.canPop() ? context.pop() : context.go(AppRoute.walkthrough);

  Future<void> _askForWords() async {
    if (!await confirmReplaceUnreadable(context, ref) || !mounted) return;
    await showMostroDialog<void>(
      context: context,
      builder: (_) => ImportMnemonicDialog(onImport: _import),
    );
  }

  Future<void> _import(List<String> words) async {
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final l10n = AppLocalizations.of(context);
    setState(() => _importing = true);
    final FirstRunImportResult result;
    try {
      result = await ref.read(firstRunImportProvider)(context).run(words);
    } catch (e) {
      unawaited(IdentityService.reportFailure('import refused', e));
      if (mounted) setState(() => _importing = false);
      messenger.showSnackBar(
        SnackBar(content: Text(importFailureMessage(e, l10n))),
      );
      return;
    }
    final notice = switch (result) {
      FirstRunImportResult.imported => null,
      FirstRunImportResult.backupStateNotSaved =>
        l10n.failedToSaveBackupStatusMessage,
      FirstRunImportResult.firstRunNotSaved => l10n.migrateFirstRunNotSaved,
    };
    if (notice != null) {
      messenger.showSnackBar(SnackBar(content: Text(notice)));
    }
    router.go(AppRoute.home);
  }

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final l10n = AppLocalizations.of(context);

    return PopScope(
      canPop: !_importing,
      child: Scaffold(
        backgroundColor: book.bg,
        appBar: redesignAppBar(
          context,
          title: l10n.migrateTitle,
          onBack: _importing ? null : _startFresh,
        ),
        body:
            _importing
                ? const Center(child: _Importing())
                // The explanation scrolls; the actions stay pinned
                // (DS-SPC-5).
                : Column(
                  children: [
                    const Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.symmetric(
                          horizontal: redesignSidePadding,
                          vertical: 24,
                        ),
                        child: _Explanation(),
                      ),
                    ),
                    SafeArea(
                      top: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          redesignSidePadding,
                          8,
                          redesignSidePadding,
                          16,
                        ),
                        child: _Actions(
                          onImport: _askForWords,
                          onStartFresh: _startFresh,
                        ),
                      ),
                    ),
                  ],
                ),
      ),
    );
  }
}

/// Who this screen is for, what importing brings, and the word for someone
/// moving from the old web address.
class _Explanation extends StatelessWidget {
  const _Explanation();

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final l10n = AppLocalizations.of(context);
    Text prose(String text) => Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 14, height: 1.45, color: book.textSecondary),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const ExcludeSemantics(
          child: MostroMascot(height: 64, mood: MostroMood.happy),
        ),
        const SizedBox(height: 16),
        Semantics(
          header: true,
          child: Text(
            l10n.migrateHeading,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: book.textBody,
            ),
          ),
        ),
        const SizedBox(height: 6),
        prose(l10n.migrateBody),
        const SizedBox(height: 12),
        prose(l10n.migrateOldAddressNote),
      ],
    );
  }
}

/// Import, the one primary, over the way back for someone new.
class _Actions extends StatelessWidget {
  const _Actions({required this.onImport, required this.onStartFresh});

  final VoidCallback onImport;
  final VoidCallback onStartFresh;

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OrderPrimaryButton(
          label: l10n.migrateImportButton,
          onPressed: onImport,
        ),
        const SizedBox(height: 4),
        TextButton(
          onPressed: onStartFresh,
          style: TextButton.styleFrom(foregroundColor: book.limeText),
          child: Text(l10n.migrateStartFresh),
        ),
      ],
    );
  }
}

/// The screen while the import and the restore run.
class _Importing extends StatelessWidget {
  const _Importing();

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularProgressIndicator(color: book.lime),
        const SizedBox(height: 16),
        Semantics(
          liveRegion: true,
          child: Text(
            AppLocalizations.of(context).migrateImporting,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              height: 1.45,
              color: book.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
