import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/features/account/restore/restore_after_switch.dart';
import 'package:mostro/features/deep_links/providers/node_link_providers.dart';
import 'package:mostro/features/deep_links/screens/node_link_screen.dart';
import 'package:mostro/features/settings/providers/mostro_nodes_provider.dart';
import 'package:mostro/features/trades/providers/trades_providers.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/l10n/app_localizations_en.dart';
import 'package:mostro/src/rust/api/node_link.dart';
import 'package:mostro/src/rust/api/types.dart';

import '../../support/provider_harness.dart';

const _active =
    '0000000000000000000000000000000000000000000000000000000000000001';
const _trusted =
    '82fa8cb978b43c79b2156585bac2c011176a21d2aead6d9f7c575c005be88390';
const _impostor =
    '79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798';
const _impostorNpub =
    'npub10xlxvlhemja6c4dqv22uapctqupfhlxm9h8z3k2e72q4k9hcz7vqpkge6d';

final _en = AppLocalizationsEn();

MostroNodeEntry _node(
  String pubkey,
  String name, {
  bool trusted = true,
  bool active = false,
}) => MostroNodeEntry(
  pubkey: pubkey,
  region: null,
  isTrusted: trusted,
  isActive: active,
  name: name,
  picture: null,
  about: null,
  website: null,
);

/// The registry as the user has it: the active node, a trusted one, and an
/// impostor the user once added by hand, whose kind 0 copies the trusted
/// node's name.
final _registry = [
  _node(_active, 'Home node', active: true),
  _node(_trusted, 'Far node'),
  _node(_impostor, 'Far node', trusted: false),
];

NodeLinkTarget _target(String pubkey, {required bool trusted}) =>
    NodeLinkTarget(
      nodePubkey: pubkey,
      nodeNpub: pubkey == _impostor ? _impostorNpub : 'npub1far',
      isTrusted: trusted,
      isActive: pubkey == _active,
    );

/// Serves [_registry] and records the node changes it is asked for.
class _FakeNodes extends MostroNodesNotifier {
  _FakeNodes({this.failSelect = false});

  final bool failSelect;
  final List<String> selected = [];

  @override
  Future<List<MostroNodeEntry>> build() async => _registry;

  @override
  Future<void> refreshMetadata() async {}

  @override
  Future<void> selectNode(String pubkey) async {
    if (failSelect) throw Exception('boom');
    selected.add(pubkey);
  }
}

int _restores = 0;

/// Opens `/node?mostro=[node]` over a stand-in Book and Settings. The core
/// answers with [answer]: a [NodeLinkTarget], or an error to throw.
Future<_FakeNodes> _pump(
  WidgetTester tester, {
  required Object answer,
  String node = 'the-link-value',
  bool? tradeInProgress = false,
  bool failSelect = false,
}) async {
  _restores = 0;
  tester.view.physicalSize = const Size(360, 900);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final fakeNodes = _FakeNodes(failSelect: failSelect);
  final container = createContainer(
    overrides: [
      nodeLinkResolverProvider.overrideWithValue((value) async {
        expect(value, node);
        if (answer is NodeLinkTarget) return answer;
        throw answer;
      }),
      tradeInProgressLookupProvider.overrideWithValue(
        () async => tradeInProgress,
      ),
      mostroNodesProvider.overrideWith(() => fakeNodes),
      mostroPubkeyProvider.overrideWith((ref) => _active),
      restoreAfterNodeSwitchProvider.overrideWithValue((_) async {
        _restores++;
      }),
    ],
  );
  final router = GoRouter(
    initialLocation: AppRoute.nodeLinkPath(node),
    routes: [
      GoRoute(
        path: AppRoute.home,
        builder: (_, __) => const Scaffold(body: Text('home')),
      ),
      GoRoute(
        path: AppRoute.settings,
        builder: (_, __) => const Scaffold(body: Text('settings')),
      ),
      GoRoute(
        path: AppRoute.nodeLink,
        builder:
            (_, state) =>
                NodeLinkScreen(node: state.uri.queryParameters['mostro']!),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: buildDarkTheme(),
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await _settle(tester);
  return fakeNodes;
}

/// Frames enough for the lookups, a sheet's entrance and a route change. Not
/// `pumpAndSettle`: the spinner and the mascot never settle.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  test('the link path carries the node as its mostro parameter', () {
    expect(AppRoute.nodeLinkPath('npub1x'), '/node?mostro=npub1x');
  });

  group('a trusted node', () {
    testWidgets('is changed to as Settings would, and Book opens', (
      tester,
    ) async {
      // Act
      final nodes = await _pump(
        tester,
        answer: _target(_trusted, trusted: true),
      );

      // Assert
      expect(nodes.selected, [_trusted]);
      expect(_restores, 1);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('with a trade in progress, asks first like Settings', (
      tester,
    ) async {
      // Arrange
      final nodes = await _pump(
        tester,
        answer: _target(_trusted, trusted: true),
        tradeInProgress: true,
      );
      expect(
        find.text(_en.nodeSwitchConfirmBody('Home node', 'Far node')),
        findsOneWidget,
      );

      // Act
      await tester.tap(find.text(_en.cancel));
      await _settle(tester);

      // Assert
      expect(nodes.selected, isEmpty);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('a failed change says so and offers a retry', (tester) async {
      // Act
      await _pump(
        tester,
        answer: _target(_trusted, trusted: true),
        failSelect: true,
      );

      // Assert
      expect(find.text(_en.nodeLinkFailedTitle), findsOneWidget);
      expect(find.text(_en.errorSwitchingNode), findsOneWidget);
      expect(find.text(_en.retry), findsOneWidget);
    });

    testWidgets('unreadable trades change nothing', (tester) async {
      // Act
      final nodes = await _pump(
        tester,
        answer: _target(_trusted, trusted: true),
        tradeInProgress: null,
      );

      // Assert
      expect(nodes.selected, isEmpty);
      expect(find.text(_en.nodeTradesCheckFailed), findsOneWidget);
    });
  });

  group('an untrusted node', () {
    testWidgets('is never changed to, and the warning says why', (
      tester,
    ) async {
      // Act
      final nodes = await _pump(
        tester,
        answer: _target(_impostor, trusted: false),
      );

      // Assert
      expect(nodes.selected, isEmpty);
      expect(_restores, 0);
      expect(find.text(_en.nodeLinkUntrustedTitle), findsOneWidget);
      expect(find.text(_en.nodeLinkImpersonationWarning), findsOneWidget);
      expect(find.text(_en.nodeLinkAddManually), findsOneWidget);
      expect(find.text(_en.nodeSwitchConfirmAction), findsNothing);
    });

    testWidgets('is shown by its key, never by the name it gives itself', (
      tester,
    ) async {
      // Act — the user once added it, and its kind 0 copies "Far node".
      await _pump(tester, answer: _target(_impostor, trusted: false));

      // Assert
      expect(find.text(_impostorNpub), findsOneWidget);
      expect(find.textContaining('Far node'), findsNothing);
    });

    testWidgets('leads back to Book', (tester) async {
      // Arrange
      await _pump(tester, answer: _target(_impostor, trusted: false));

      // Act
      await tester.tap(find.text(_en.nodeLinkBackToBook));
      await _settle(tester);

      // Assert
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('points to Settings, where a node is added by hand', (
      tester,
    ) async {
      // Arrange
      final nodes = await _pump(
        tester,
        answer: _target(_impostor, trusted: false),
      );

      // Act
      await tester.ensureVisible(find.text(_en.nodeLinkOpenSettings));
      await tester.tap(find.text(_en.nodeLinkOpenSettings));
      await _settle(tester);

      // Assert
      expect(find.text('settings'), findsOneWidget);
      expect(nodes.selected, isEmpty);
    });
  });

  testWidgets('the active node just opens Book', (tester) async {
    // Act
    final nodes = await _pump(tester, answer: _target(_active, trusted: false));

    // Assert
    expect(nodes.selected, isEmpty);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('an unreadable key is refused with nothing to retry', (
    tester,
  ) async {
    // Act
    final nodes = await _pump(
      tester,
      answer: Exception('InvalidNodeLink: InvalidPubkey'),
    );

    // Assert
    expect(nodes.selected, isEmpty);
    expect(find.text(_en.orderLinkInvalidTitle), findsOneWidget);
    expect(find.text(_en.nodeLinkInvalidBody), findsOneWidget);
    expect(find.text(_en.retry), findsNothing);
  });
}
