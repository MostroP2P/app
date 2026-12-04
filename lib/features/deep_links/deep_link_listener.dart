import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mostro/core/app_routes.dart';
import 'package:mostro/features/deep_links/models/app_link_rules.dart';
import 'package:mostro/features/deep_links/models/order_link_rules.dart';
import 'package:mostro/features/walkthrough/providers/first_run_provider.dart';

/// Hands the links the OS opens the app with to the screen that does
/// everything else: a `mostro:` order link to the order link screen
/// (`OrderLinkScreen`), and a node link — `mostro:node?mostro=…` or
/// `https://app.mostro.network/#/node?mostro=…` (#951, [parseAppLink]) — to
/// the node link screen (`NodeLinkScreen`), which asks the core whether the
/// node is trusted. Any other fragment on that web address opens Book.
///
/// A link comes from outside the app, so it is a `go`, as a notification tap
/// is (FR-057a): the screen opens on Book, not over the screens the user had
/// open, and back ends there.
///
/// Wraps the app root, like `TradeActionListener`, and listens for the whole
/// session. The link that launched the app arrives here too, as the first
/// event: `app_links` keeps it until someone listens.
///
/// An order link that arrives during the first run waits for it to end — the
/// router would send the order link screen to the walkthrough and lose it. A
/// node link does not wait: the first-run redirect keeps its `mostro=` value
/// (`/walkthrough?mostro=…`, #949). The same link twice within
/// [duplicateWindow] opens once: a platform may hand the launch link over
/// again, as v1 saw.
class DeepLinkListener extends ConsumerStatefulWidget {
  const DeepLinkListener({
    super.key,
    required this.child,
    this.links,
    this.open,
  });

  final Widget child;

  /// Test seam — production listens to the OS through `app_links`. The web
  /// gets none: a page cannot be the handler of a `mostro:` link.
  final Stream<String>? links;

  /// Test seam — production goes to the destination on the global
  /// [appRouter].
  final void Function(String destination)? open;

  static const duplicateWindow = Duration(seconds: 2);

  @override
  ConsumerState<DeepLinkListener> createState() => _DeepLinkListenerState();
}

class _DeepLinkListenerState extends ConsumerState<DeepLinkListener> {
  StreamSubscription<String>? _subscription;

  /// A link that arrived before the first run ended.
  String? _waiting;

  String? _lastLink;
  DateTime? _lastAt;

  @override
  void initState() {
    super.initState();
    // After the first frame, so the router has its first location before a
    // link moves it.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _subscription = (widget.links ?? _osLinks()).listen(
        _onLink,
        onError: (Object e) => debugPrint('[deep-link] link stream failed: $e'),
      );
    });
  }

  static Stream<String> _osLinks() =>
      kIsWeb ? const Stream.empty() : AppLinks().stringLinkStream;

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  void _onLink(String raw) {
    final link = raw.trim();
    // `mostro:` and the app's web address are what is registered, but a
    // platform may still pass on something else (the web's page address, a
    // desktop argument). The node form is asked first: it is a `mostro:` link
    // too.
    final appLink = parseAppLink(link);
    if (appLink == null && !isOrderLink(link)) return;

    final now = clock.now();
    final lastAt = _lastAt;
    if (link == _lastLink &&
        lastAt != null &&
        now.difference(lastAt) < DeepLinkListener.duplicateWindow) {
      return;
    }
    _lastLink = link;
    _lastAt = now;

    final firstRunDone = ref.read(firstRunProvider).valueOrNull == true;
    switch (appLink) {
      case NodeAppLink(:final node):
        _go(AppRoute.nodeLinkPath(node));
      case BookAppLink():
        // Before the first run ends Book is the walkthrough: going there
        // would drop the `mostro=` value a node link left on it.
        if (firstRunDone) _go(AppRoute.home);
      case null:
        if (firstRunDone) {
          _go(AppRoute.orderLinkPath(link));
        } else {
          _waiting = link;
        }
    }
  }

  void _go(String destination) {
    final open =
        widget.open ?? (String destination) => appRouter.go(destination);
    try {
      open(destination);
    } catch (e) {
      debugPrint('[deep-link] could not open $destination: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<bool>>(firstRunProvider, (_, next) {
      final link = _waiting;
      if (link == null || next.valueOrNull != true) return;
      _waiting = null;
      _go(AppRoute.orderLinkPath(link));
    });
    return widget.child;
  }
}
