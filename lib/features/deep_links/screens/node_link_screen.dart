import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/features/deep_links/models/node_link_rules.dart';
import 'package:mostro/features/deep_links/providers/node_link_providers.dart';
import 'package:mostro/features/order/widgets/order_detail_cards.dart'
    show OrderPrimaryButton;
import 'package:mostro/features/settings/models/node_display.dart';
import 'package:mostro/features/settings/providers/mostro_nodes_provider.dart';
import 'package:mostro/features/settings/services/node_switch.dart';
import 'package:mostro/features/settings/widgets/node_operator_disclaimer.dart'
    show NodeWarningNote;
import 'package:mostro/features/settings/widgets/node_switch_confirm_sheet.dart';
import 'package:mostro/features/trades/providers/trades_providers.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/mascot/mostro_mascot.dart';
import 'package:mostro/shared/mascot/mostro_mood.dart';
import 'package:mostro/shared/widgets/redesign_app_bar.dart';
import 'package:mostro/src/rust/api/node_link.dart';
import 'package:mostro/src/rust/api/types.dart';

/// Opens a node link (`#/node?mostro=<npub | hex>`, #949).
///
/// A node in the trusted registry is changed to as Settings would — the
/// word about a trade left behind, the restore sheet — and the user lands on
/// Book with its orders. Any other node, one the user added by hand
/// included, is **never** changed to from a link: anyone can run a node and
/// copy a trusted one's name and picture, so the screen says the node is
/// unknown, shows it only by its key, and points to Settings, where adding it
/// is the user's own deliberate step.
class NodeLinkScreen extends ConsumerStatefulWidget {
  const NodeLinkScreen({super.key, required this.node});

  /// The link's `mostro=` value, unchecked.
  final String node;

  @override
  ConsumerState<NodeLinkScreen> createState() => _NodeLinkScreenState();
}

class _NodeLinkScreenState extends ConsumerState<NodeLinkScreen> {
  NodeLinkFailure? _failure;

  /// The node the link names, once it turned out not to be trusted.
  NodeLinkTarget? _untrusted;

  /// The node being changed to, while that happens.
  String? _changingTo;

  /// A trusted node whose switch was reported failed. The failure can come
  /// after the choice was persisted, so a retry that finds it active still
  /// owes the user the restore a switch ends with.
  String? _unfinishedSwitch;

  /// Bumped for every link this screen opens. go_router reuses the page when
  /// only the query changes, so work for an earlier link checks it after each
  /// wait and gives up instead of acting on the new one.
  int _attempt = 0;

  /// A switch has started: it runs to its end, restore included, whatever
  /// link comes meanwhile — stopping half way would leave the node changed
  /// without the restore that goes with it.
  bool _switching = false;

  /// A new link came while [_switching]; it opens once the switch is done.
  bool _linkChangedDuringSwitch = false;

  /// The question before leaving a trade behind is on screen. A new link
  /// closes it: its answer was about the earlier link's node.
  bool _confirming = false;

  @override
  void initState() {
    super.initState();
    _open();
  }

  @override
  void didUpdateWidget(NodeLinkScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.node == widget.node) return;
    if (_switching) {
      // A switch under way finishes first, restore included: the new link
      // opens once it has.
      _linkChangedDuringSwitch = true;
      return;
    }
    if (_confirming) _closeConfirmation();
    _restart();
  }

  /// Closes the question an earlier link asked. After this frame, not during
  /// the rebuild that brought the new link; the new link's own question, if
  /// any, comes later, once its lookups are answered.
  void _closeConfirmation() {
    _confirming = false;
    final page = ModalRoute.of(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || page == null) return;
      Navigator.of(context).popUntil((route) => route == page);
    });
  }

  /// Forgets what the earlier link led to and opens the current one. A
  /// restore still owed ([_unfinishedSwitch]) stays owed: the node it is for
  /// may be the active one whatever link comes next.
  void _restart() {
    setState(() {
      _failure = null;
      _untrusted = null;
      _changingTo = null;
    });
    _open();
  }

  /// Opens a link that arrived while a switch ran; whether there was one.
  bool _openChangedLink() {
    if (!_linkChangedDuringSwitch) return false;
    _linkChangedDuringSwitch = false;
    _restart();
    return true;
  }

  /// Whether a newer link took this screen from the work of [attempt].
  bool _stale(int attempt) => attempt != _attempt;

  Future<void> _open() async {
    final attempt = ++_attempt;
    final NodeLinkTarget target;
    try {
      target = await ref.read(nodeLinkResolverProvider)(widget.node);
    } catch (e) {
      debugPrint('[node-link] unreadable link: $e');
      if (mounted && !_stale(attempt)) _fail(NodeLinkFailure.invalidLink);
      return;
    }
    if (!mounted || _stale(attempt)) return;
    if (target.isActive) {
      if (target.isTrusted && _unfinishedSwitch == target.nodePubkey) {
        await _finishSwitch(attempt, target.nodePubkey);
      } else {
        _toBook();
      }
    } else if (!target.isTrusted) {
      setState(() => _untrusted = target);
    } else {
      await _changeTo(attempt, target.nodePubkey);
    }
  }

  /// Changes to a trusted node, the Settings path.
  Future<void> _changeTo(int attempt, String pubkey) async {
    final nodes = await _registry();
    if (!mounted || _stale(attempt)) return;
    final inProgress = await ref.read(tradeInProgressLookupProvider)();
    if (!mounted || _stale(attempt)) return;
    if (inProgress == null) {
      _fail(NodeLinkFailure.tradesUnreadable);
      return;
    }
    final nodeName = nodeNameOf(pubkey, nodes);
    if (inProgress) {
      _confirming = true;
      final confirmed = await showNodeSwitchConfirmSheet(
        context,
        currentNode: nodeNameOf(ref.read(mostroPubkeyProvider), nodes),
        newNode: nodeName,
      );
      if (!mounted || _stale(attempt)) return;
      _confirming = false;
      if (!confirmed) {
        _toBook();
        return;
      }
    }

    setState(() => _changingTo = nodeName);
    _switching = true;
    try {
      if (!await switchActiveNode(ref, pubkey)) {
        final wentThrough = await _activeAfterFailure(pubkey);
        if (!mounted) return;
        if (wentThrough != true) {
          // Not changed, or not known: a retry that finds it active restores.
          if (wentThrough == null) _unfinishedSwitch = pubkey;
          if (!_openChangedLink()) _fail(NodeLinkFailure.nodeChangeFailed);
          return;
        }
        // Persisted before it failed: the node did change, and the restore
        // is owed now, before any link that came meanwhile.
      }
      if (!mounted) return;
      _unfinishedSwitch = null;
      await afterNodeSwitch(context, ref, nodeName);
    } finally {
      _switching = false;
    }
    if (!mounted || _openChangedLink()) return;
    _toBook();
  }

  /// Whether [pubkey] is the active node after its switch reported failure,
  /// which can come after the choice was persisted; null when the core
  /// cannot say.
  Future<bool?> _activeAfterFailure(String pubkey) async {
    try {
      return (await ref.read(nodeLinkResolverProvider)(pubkey)).isActive;
    } catch (e) {
      debugPrint('[node-link] active node unknown after a failed switch: $e');
      return null;
    }
  }

  /// The restore a switch reported failed still owes, once the node turned
  /// out active after all. Like a switch, it runs to its end whatever link
  /// comes meanwhile.
  Future<void> _finishSwitch(int attempt, String pubkey) async {
    final nodes = await _registry();
    if (!mounted || _stale(attempt)) return;
    _unfinishedSwitch = null;
    _switching = true;
    try {
      await afterNodeSwitch(context, ref, nodeNameOf(pubkey, nodes));
    } finally {
      _switching = false;
    }
    if (!mounted || _openChangedLink() || _stale(attempt)) return;
    _toBook();
  }

  /// The node registry, or none when it cannot be read: the trusted node is
  /// then named by its key, which is all a name is here.
  Future<List<MostroNodeEntry>> _registry() async {
    try {
      return await ref.read(mostroNodesProvider.future);
    } catch (e) {
      debugPrint('[node-link] node registry unavailable: $e');
      return const [];
    }
  }

  void _fail(NodeLinkFailure failure) {
    if (!mounted) return;
    setState(() {
      _failure = failure;
      _changingTo = null;
    });
  }

  void _retry() {
    setState(() => _failure = null);
    _open();
  }

  /// Book, as a fresh stack: the link screen is not something to come back to.
  void _toBook() => context.go(AppRoute.home);

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final l10n = AppLocalizations.of(context);
    final failure = _failure;
    final untrusted = _untrusted;

    Widget scrolling(Widget child) => SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: redesignSidePadding,
        vertical: 24,
      ),
      child: child,
    );

    final Widget body;
    if (failure != null) {
      body = Center(
        child: scrolling(
          _Failed(
            failure: failure,
            onRetry: failure == NodeLinkFailure.invalidLink ? null : _retry,
          ),
        ),
      );
    } else if (untrusted != null) {
      // The warning scrolls; the way out stays pinned (DS-SPC-5).
      body = Column(
        children: [
          Expanded(child: scrolling(_Untrusted(npub: untrusted.nodeNpub))),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                redesignSidePadding,
                8,
                redesignSidePadding,
                16,
              ),
              child: _UntrustedActions(
                onBook: _toBook,
                onSettings: () => context.go(AppRoute.settings),
              ),
            ),
          ),
        ],
      );
    } else {
      body = Center(
        child: scrolling(
          _Waiting(
            text:
                _changingTo == null
                    ? l10n.nodeLinkChecking
                    : l10n.orderLinkSwitching(_changingTo!),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: book.bg,
      appBar: redesignAppBar(
        context,
        title: l10n.nodeLinkTitle,
        onBack: _toBook,
      ),
      body: body,
    );
  }
}

/// The screen while it works: a spinner and what it is doing.
class _Waiting extends StatelessWidget {
  const _Waiting({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularProgressIndicator(color: book.lime),
        const SizedBox(height: 16),
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            height: 1.45,
            color: book.textSecondary,
          ),
        ),
      ],
    );
  }
}

/// A node outside the trusted registry: said so, shown by its key alone —
/// never by the name or picture it gives itself — with no way to change to it
/// from here. Settings is where a node is added, by hand.
class _Untrusted extends StatelessWidget {
  const _Untrusted({required this.npub});

  final String npub;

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
          child: MostroMascot(height: 64, mood: MostroMood.refused),
        ),
        const SizedBox(height: 16),
        // Replaces the spinner while the user watches (DS-A11Y-2).
        Semantics(
          liveRegion: true,
          child: Text(
            l10n.nodeLinkUntrustedTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: book.textBody,
            ),
          ),
        ),
        const SizedBox(height: 6),
        prose(l10n.nodeLinkUntrustedBody),
        const SizedBox(height: 16),
        Text(
          l10n.nodeLinkKeyLabel,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: book.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        SelectableText(
          npub,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            height: 1.45,
            fontFamily: 'monospace',
            color: book.textBody,
          ),
        ),
        const SizedBox(height: 16),
        NodeWarningNote(l10n.nodeLinkImpersonationWarning),
        const SizedBox(height: 12),
        prose(l10n.nodeLinkAddManually),
      ],
    );
  }
}

/// The untrusted screen's actions: back to Book, the one primary, and the
/// way to Settings, where a node is added or chosen by hand.
class _UntrustedActions extends StatelessWidget {
  const _UntrustedActions({required this.onBook, required this.onSettings});

  final VoidCallback onBook;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OrderPrimaryButton(label: l10n.nodeLinkBackToBook, onPressed: onBook),
        const SizedBox(height: 4),
        TextButton(
          onPressed: onSettings,
          style: TextButton.styleFrom(foregroundColor: book.limeText),
          child: Text(l10n.nodeLinkOpenSettings),
        ),
      ],
    );
  }
}

/// Why the link led nowhere: the mascot, a title, the reason, and a retry
/// when trying again may help.
class _Failed extends StatelessWidget {
  const _Failed({required this.failure, required this.onRetry});

  final NodeLinkFailure failure;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final l10n = AppLocalizations.of(context);
    final (title, reason) = switch (failure) {
      NodeLinkFailure.invalidLink => (
        l10n.orderLinkInvalidTitle,
        l10n.nodeLinkInvalidBody,
      ),
      NodeLinkFailure.nodeChangeFailed => (
        l10n.nodeLinkFailedTitle,
        l10n.errorSwitchingNode,
      ),
      NodeLinkFailure.tradesUnreadable => (
        l10n.nodeLinkFailedTitle,
        l10n.nodeTradesCheckFailed,
      ),
    };

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const ExcludeSemantics(
          child: MostroMascot(height: 64, mood: MostroMood.refused),
        ),
        const SizedBox(height: 16),
        Semantics(
          liveRegion: true,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: book.textBody,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          reason,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            height: 1.45,
            color: book.textSecondary,
          ),
        ),
        if (onRetry != null) ...[
          const SizedBox(height: 8),
          TextButton(
            onPressed: onRetry,
            style: TextButton.styleFrom(foregroundColor: book.limeText),
            child: Text(l10n.retry),
          ),
        ],
      ],
    );
  }
}
