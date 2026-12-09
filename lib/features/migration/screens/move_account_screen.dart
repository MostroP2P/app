import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/services/identity_service.dart'
    show IdentityNotSaved, PreviousIdentityNotReloaded;
import 'package:mostro/features/account/providers/backup_reminder_provider.dart';
import 'package:mostro/features/account/providers/privacy_mode_provider.dart';
import 'package:mostro/features/account/widgets/backup_trigger_sheet.dart';
import 'package:mostro/features/migration/models/move_checklist.dart';
import 'package:mostro/features/migration/models/web_origin.dart';
import 'package:mostro/features/migration/providers/move_providers.dart';
import 'package:mostro/features/order/widgets/order_detail_cards.dart'
    show OrderPrimaryButton;
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/widgets/mostro_modal.dart';
import 'package:mostro/shared/widgets/redesign_app_bar.dart';
import 'package:mostro/src/rust/api/types.dart' show FundsAtRisk;

const _cardRadius = BorderRadius.all(Radius.circular(18));

/// The guided move off the old web address — Route `/move_account` (#958).
///
/// Three checks, then the new address: trades in progress (a warning: the
/// restore brings them back), payouts and ecash that stay in this browser
/// (they block until the user says they understand), and the 12 words
/// (backed up first, with the usual backup flow). The new address opens in a
/// new tab, on its import screen, with nothing in the link but the route.
/// Once moved, the account can be forgotten in this browser.
class MoveAccountScreen extends ConsumerStatefulWidget {
  const MoveAccountScreen({super.key});

  @override
  ConsumerState<MoveAccountScreen> createState() => _MoveAccountScreenState();
}

class _MoveAccountScreenState extends ConsumerState<MoveAccountScreen> {
  /// What the identity holds: null when it could not be read. Read again
  /// whenever a payout claim changes: one stored while the screen is open
  /// must reach the gate before the new address does. The first read waits
  /// for the claim listener, so no change falls between the two; without
  /// the listener the checks are unknown, as when the read itself fails.
  late Future<List<FundsAtRisk>?> _risks = _listenThenRead();
  StreamSubscription<Object?>? _claimChanges;
  bool _acknowledged = false;
  bool _tradesAcknowledged = false;

  @override
  void dispose() {
    _claimChanges?.cancel();
    super.dispose();
  }

  Future<List<FundsAtRisk>?> _listenThenRead() async {
    try {
      final changes = await ref.read(moveClaimUpdatesProvider)();
      if (mounted) _claimChanges = changes.listen((_) => _readAgain());
    } catch (e) {
      // An empty read is not enough without the listener: a claim stored
      // later would never reach the gate. Unknown blocks until acknowledged.
      debugPrint('[migrate] payout claim changes not followed: $e');
      return null;
    }
    return _readRisks();
  }

  void _readAgain() {
    if (!mounted) return;
    final risks = _readRisks();
    // A block, not an arrow: an arrow would hand setState the Future.
    setState(() {
      _risks = risks;
    });
  }

  Future<List<FundsAtRisk>?> _readRisks() async {
    try {
      return await ref.read(moveFundsAtRiskProvider)();
    } catch (e) {
      debugPrint('[migrate] funds at risk unreadable: $e');
      return null;
    }
  }

  Future<void> _openNewAddress() async {
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).moveOpenFailed;
    var opened = false;
    try {
      opened = await ref.read(openNewAddressProvider)(newAddressMigrateUrl);
    } catch (e) {
      debugPrint('[migrate] new address not opened: $e');
    }
    if (!opened) messenger.showSnackBar(SnackBar(content: Text(failed)));
  }

  /// Forget the account here, once the user confirms it works on the new
  /// address — which this origin cannot see for itself. The dialog stays
  /// open, its answer busy, until the replacement ends (DS-CMP-2).
  Future<void> _confirmForget() async {
    if (!ref.read(onOldWebOriginProvider)) return;
    final container = ProviderScope.containerOf(context, listen: false);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final l10n = AppLocalizations.of(context);
    final outcome = await showMostroDialog<_ForgetOutcome>(
      context: context,
      builder:
          (_) => _ForgetDialog(
            forget: () => ref.read(forgetAccountProvider)(container).run(),
          ),
    );
    if (outcome == null) return;
    final error = outcome.error;
    if (error == null) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.moveForgetDone)));
      router.go(AppRoute.home);
      return;
    }
    debugPrint('[migrate] account not forgotten: $error');
    messenger.showSnackBar(
      SnackBar(content: Text(_forgetFailureMessage(l10n, error))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final l10n = AppLocalizations.of(context);
    final backedUp = ref.watch(backupCompletedProvider);
    final fullPrivacy = ref.watch(privacyModeProvider);

    return Scaffold(
      backgroundColor: book.bg,
      appBar: redesignAppBar(
        context,
        title: l10n.moveScreenTitle,
        onBack:
            () => context.canPop() ? context.pop() : context.go(AppRoute.home),
      ),
      body: FutureBuilder<List<FundsAtRisk>?>(
        future: _risks,
        builder: (context, snapshot) {
          final reading = snapshot.connectionState != ConnectionState.done;
          // A re-read keeps the last answer on screen, the way out closed.
          if (reading && !snapshot.hasData) {
            return Center(child: CircularProgressIndicator(color: book.lime));
          }
          final list = MoveChecklist(
            risks: snapshot.data,
            backedUp: backedUp,
            strandedAcknowledged: _acknowledged,
            fullPrivacy: fullPrivacy,
            tradesAcknowledged: _tradesAcknowledged,
          );
          // The checks scroll; the way out stays pinned (DS-SPC-5).
          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: redesignSidePadding,
                    vertical: 16,
                  ),
                  children: [
                    Text(
                      l10n.moveScreenIntro,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.45,
                        color: book.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _TradesStep(
                      list: list,
                      onAcknowledge:
                          (value) =>
                              setState(() => _tradesAcknowledged = value),
                    ),
                    const SizedBox(height: 12),
                    _FundsStep(
                      list: list,
                      onAcknowledge:
                          (value) => setState(() => _acknowledged = value),
                    ),
                    const SizedBox(height: 12),
                    _BackupStep(backedUp: backedUp),
                  ],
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
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      OrderPrimaryButton(
                        label: l10n.moveOpenNewAddress,
                        onPressed:
                            list.canOpenNewAddress && !reading
                                ? _openNewAddress
                                : null,
                      ),
                      // Once the move can be made at all: forgetting asks
                      // for the same backup and acknowledgement first.
                      if (list.canOpenNewAddress &&
                          !reading &&
                          ref.watch(onOldWebOriginProvider)) ...[
                        const SizedBox(height: 4),
                        TextButton(
                          onPressed: _confirmForget,
                          style: TextButton.styleFrom(
                            foregroundColor: book.textSecondary,
                            minimumSize: const Size.fromHeight(48),
                          ),
                          child: Text(l10n.moveForgetLink),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// How a step stands: done, a warning, or blocking.
enum _StepState { done, warning, blocking }

/// One check: its state's icon, a title, what it found, and an optional
/// control under it.
class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.state,
    required this.title,
    required this.body,
    this.footer,
  });

  final _StepState state;
  final String title;
  final String body;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final (icon, color) = switch (state) {
      _StepState.done => (Icons.check_circle_outline, book.limeIcon),
      _StepState.warning => (Icons.info_outline, book.warningIcon),
      _StepState.blocking => (Icons.warning_amber_rounded, book.blockingIcon),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: book.surface,
        borderRadius: _cardRadius,
        border: Border.all(color: book.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: book.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  // What the check found arrives after a read, and changes
                  // while the user watches (a backup done, a claim stored):
                  // announced (DS-A11Y-2).
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      body,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.45,
                        color: book.textSecondary,
                      ),
                    ),
                  ),
                  if (footer case final footer?) footer,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TradesStep extends StatelessWidget {
  const _TradesStep({required this.list, required this.onAcknowledge});

  final MoveChecklist list;
  final ValueChanged<bool> onAcknowledge;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final count = list.tradesInProgress;
    // Full privacy mode: what the import cannot bring back blocks, like the
    // payouts and ecash below.
    if (list.tradesStayBehind) {
      return _StepCard(
        state:
            list.tradesAcknowledged ? _StepState.warning : _StepState.blocking,
        title: l10n.moveStepTradesTitle,
        body:
            list.unreadable
                ? l10n.moveStepTradesUnknownPrivate
                : l10n.moveStepTradesSomePrivate(count),
        footer: _LossAcknowledgement(
          value: list.tradesAcknowledged,
          onChanged: onAcknowledge,
        ),
      );
    }
    return _StepCard(
      state:
          list.unreadable || count > 0 ? _StepState.warning : _StepState.done,
      title: l10n.moveStepTradesTitle,
      body:
          list.unreadable
              ? l10n.moveStepTradesUnknown
              : count > 0
              ? l10n.moveStepTradesSome(count)
              : l10n.moveStepTradesNone,
    );
  }
}

class _FundsStep extends StatelessWidget {
  const _FundsStep({required this.list, required this.onAcknowledge});

  final MoveChecklist list;
  final ValueChanged<bool> onAcknowledge;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (!list.mayStrandFunds) {
      return _StepCard(
        state: _StepState.done,
        title: l10n.moveStepFundsTitle,
        body: l10n.moveStepFundsNone,
      );
    }
    return _StepCard(
      state:
          list.strandedAcknowledged ? _StepState.warning : _StepState.blocking,
      title: l10n.moveStepFundsTitle,
      body:
          list.unreadable ? l10n.moveStepFundsUnknown : l10n.moveStepFundsSome,
      footer: _LossAcknowledgement(
        value: list.strandedAcknowledged,
        onChanged: onAcknowledge,
      ),
    );
  }
}

/// "I understand they will be lost", under a step that blocks until said.
class _LossAcknowledgement extends StatelessWidget {
  const _LossAcknowledgement({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final book = OrderBookPalette.of(context);
    return CheckboxListTile(
      value: value,
      onChanged: (value) => onChanged(value ?? false),
      contentPadding: EdgeInsets.zero,
      controlAffinity: ListTileControlAffinity.leading,
      activeColor: book.lime,
      checkColor: book.onLime,
      title: Text(
        l10n.moveStepFundsAcknowledge,
        style: TextStyle(fontSize: 13, color: book.textBody),
      ),
    );
  }
}

class _BackupStep extends StatelessWidget {
  const _BackupStep({required this.backedUp});

  final bool backedUp;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final book = OrderBookPalette.of(context);
    return _StepCard(
      state: backedUp ? _StepState.done : _StepState.blocking,
      title: l10n.moveStepBackupTitle,
      body: backedUp ? l10n.moveStepBackupDone : l10n.moveStepBackupNeeded,
      footer:
          backedUp
              ? null
              : Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  onPressed: () => showBackupTriggerSheet(context),
                  style: TextButton.styleFrom(
                    foregroundColor: book.limeText,
                    minimumSize: const Size(48, 48),
                  ),
                  child: Text(l10n.moveStepBackupAction),
                ),
              ),
    );
  }
}

/// What the forgetting ended in; `error` is null when it went through.
class _ForgetOutcome {
  const _ForgetOutcome([this.error]);

  final Object? error;
}

/// The words a failed forgetting is told in. Each says what is left: a
/// refusal changed nothing; the other two did change something.
String _forgetFailureMessage(
  AppLocalizations l10n,
  Object error,
) => switch (error) {
  // Half done: the screen stays, and a retry writes it again.
  IdentityNotSaved() => l10n.moveForgetNotSaved,
  // The old account is off the session and could not be loaded back.
  PreviousIdentityNotReloaded() => l10n.identitySwapPreviousNotReloadedMessage,
  _ => l10n.moveForgetFailed,
};

/// The confirmation, kept open with its answer busy while the account is
/// replaced, so it cannot be started twice; it closes with the outcome.
class _ForgetDialog extends StatefulWidget {
  const _ForgetDialog({required this.forget});

  final Future<void> Function() forget;

  @override
  State<_ForgetDialog> createState() => _ForgetDialogState();
}

class _ForgetDialogState extends State<_ForgetDialog> {
  bool _busy = false;

  Future<void> _run() async {
    setState(() => _busy = true);
    Object? error;
    try {
      await widget.forget();
    } catch (e) {
      error = e;
    }
    if (mounted) Navigator.pop(context, _ForgetOutcome(error));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PopScope(
      canPop: !_busy,
      child: MostroDialog(
        title: l10n.moveForgetDialogTitle,
        body: l10n.moveForgetDialogBody,
        secondary: ModalAction(
          label: l10n.cancel,
          onPressed: _busy ? null : () => Navigator.pop(context),
        ),
        primary: ModalAction(
          label: l10n.moveForgetConfirm,
          tone: ModalTone.destructive,
          busy: _busy,
          onPressed: _busy ? null : _run,
        ),
      ),
    );
  }
}
