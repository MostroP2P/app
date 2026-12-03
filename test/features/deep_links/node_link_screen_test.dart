import 'dart:async';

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

/// The trusted node, as the core reports it once it is the active one.
const _activeTrusted = NodeLinkTarget(
  nodePubkey: _trusted,
  nodeNpub: 'npub1far',
  isTrusted: true,
  isActive: true,
);

/// Serves [_registry] and records the node changes it is asked for.
class _FakeNodes extends MostroNodesNotifier {
  _FakeNodes({
    this.failSelect = false,
    this.persistBeforeFail = false,
    this.selectGate,
  });

  final bool failSelect;

  /// Fails like `selectNode` does when the registry reload breaks: after the
  /// choice was persisted and the app holds the new node.
  final bool persistBeforeFail;

  /// Holds every selection until it completes.
  final Future<void>? selectGate;
  final List<String> selected = [];

  @override
  Future<List<MostroNodeEntry>> build() async => _registry;

  @override
  Future<void> refreshMetadata() async {}

  @override
  Future<void> selectNode(String pubkey) async {
    await selectGate;
    if (persistBeforeFail) {
      ref.read(mostroPubkeyProvider.notifier).state = pubkey;
    }
    if (failSelect) throw Exception('boom');
    selected.add(pubkey);
  }
}

int _restores = 0;

/// The router [_pump] built, for a test that follows a second link.
late GoRouter _router;

/// Opens `/node?mostro=[node]` over a stand-in Book and Settings. The core
/// answers each lookup in turn from [answers] (or [answer] alone): a
/// [NodeLinkTarget], a [Completer] of one, or an error to throw.
Future<_FakeNodes> _pump(
  WidgetTester tester, {
  Object? answer,
  List<Object>? answers,
  String node = 'the-link-value',
  bool? tradeInProgress = false,
  bool failSelect = false,
  bool persistBeforeFail = false,
  Future<void>? selectGate,
  Future<void>? restoreGate,
  Locale locale = const Locale('en'),
  double textScale = 1,
  Size size = const Size(360, 900),
}) async {
  _restores = 0;
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final fakeNodes = _FakeNodes(
    failSelect: failSelect,
    persistBeforeFail: persistBeforeFail,
    selectGate: selectGate,
  );
  final pending = <Object>[...?answers, if (answer != null) answer];
  final container = createContainer(
    overrides: [
      nodeLinkResolverProvider.overrideWithValue((value) async {
        final next = pending.removeAt(0);
        if (next is NodeLinkTarget) return next;
        if (next is Completer<NodeLinkTarget>) return next.future;
        throw next;
      }),
      tradeInProgressLookupProvider.overrideWithValue(
        () async => tradeInProgress,
      ),
      mostroNodesProvider.overrideWith(() => fakeNodes),
      mostroPubkeyProvider.overrideWith((ref) => _active),
      restoreAfterNodeSwitchProvider.overrideWithValue((_) async {
        _restores++;
        await restoreGate;
      }),
    ],
  );
  final router =
      _router = GoRouter(
        initialLocation: AppRoute.nodeLinkPath(node),
        routes: [
          // Nested under Book, as in the app, so a system back has a page to
          // return to.
          GoRoute(
            path: AppRoute.home,
            builder: (_, __) => const Scaffold(body: Text('home')),
            routes: [
              GoRoute(
                path: AppRoute.nodeLink.substring(1),
                builder:
                    (_, state) => NodeLinkScreen(
                      node: state.uri.queryParameters['mostro']!,
                    ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoute.settings,
            builder: (_, __) => const Scaffold(body: Text('settings')),
          ),
        ],
      );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: buildDarkTheme(),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
        builder:
            (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(textScale)),
              child: child!,
            ),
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

    testWidgets('a failed change that went through restores at once', (
      tester,
    ) async {
      // Act — the switch failed after the choice was persisted.
      await _pump(
        tester,
        answers: [_target(_trusted, trusted: true), _activeTrusted],
        failSelect: true,
      );

      // Assert
      expect(_restores, 1);
      expect(find.text(_en.retry), findsNothing);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('a failed change says so and offers a retry', (tester) async {
      // Act — the core then confirms the node did not change.
      await _pump(
        tester,
        answers: [
          _target(_trusted, trusted: true),
          _target(_trusted, trusted: true),
        ],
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
  group('a second link while the screen is open', () {
    testWidgets('is resolved, not left showing the first one', (tester) async {
      // Arrange
      final nodes = await _pump(
        tester,
        answers: [
          _target(_impostor, trusted: false),
          _target(_trusted, trusted: true),
        ],
      );
      expect(find.text(_en.nodeLinkUntrustedTitle), findsOneWidget);

      // Act
      _router.go(AppRoute.nodeLinkPath('another-value'));
      await _settle(tester);

      // Assert
      expect(nodes.selected, [_trusted]);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('the first link, answered late, changes nothing', (
      tester,
    ) async {
      // Arrange — the first lookup is still out when the second link comes.
      final late = Completer<NodeLinkTarget>();
      final nodes = await _pump(
        tester,
        answers: [late, _target(_impostor, trusted: false)],
      );

      // Act
      _router.go(AppRoute.nodeLinkPath('another-value'));
      await _settle(tester);
      late.complete(_target(_trusted, trusted: true));
      await _settle(tester);

      // Assert
      expect(nodes.selected, isEmpty);
      expect(find.text(_en.nodeLinkUntrustedTitle), findsOneWidget);
    });

    testWidgets('a switch under way finishes, restore included, first', (
      tester,
    ) async {
      // Arrange — the switch to the trusted node is still running.
      final gate = Completer<void>();
      final nodes = await _pump(
        tester,
        answers: [
          _target(_trusted, trusted: true),
          _target(_impostor, trusted: false),
        ],
        selectGate: gate.future,
      );

      // Act
      _router.go(AppRoute.nodeLinkPath('another-value'));
      await _settle(tester);
      gate.complete();
      await _settle(tester);

      // Assert
      expect(nodes.selected, [_trusted]);
      expect(_restores, 1);
      expect(find.text(_en.nodeLinkUntrustedTitle), findsOneWidget);
    });

    testWidgets('a failed switch that went through restores before it', (
      tester,
    ) async {
      // Arrange — the switch is running, and will fail after persisting.
      final gate = Completer<void>();
      await _pump(
        tester,
        answers: [
          _target(_trusted, trusted: true),
          _activeTrusted,
          _target(_impostor, trusted: false),
        ],
        failSelect: true,
        selectGate: gate.future,
      );

      // Act
      _router.go(AppRoute.nodeLinkPath('another-value'));
      await _settle(tester);
      gate.complete();
      await _settle(tester);

      // Assert
      expect(_restores, 1);
      expect(find.text(_en.nodeLinkUntrustedTitle), findsOneWidget);
    });

    testWidgets('a failed switch the core cannot check restores before it', (
      tester,
    ) async {
      // Arrange — the switch fails after persisting, and the check that
      // follows cannot be answered: the node the app holds decides.
      final gate = Completer<void>();
      await _pump(
        tester,
        answers: [
          _target(_trusted, trusted: true),
          Exception('unreadable'),
          _target(_impostor, trusted: false),
        ],
        failSelect: true,
        persistBeforeFail: true,
        selectGate: gate.future,
      );

      // Act
      _router.go(AppRoute.nodeLinkPath('another-value'));
      await _settle(tester);
      gate.complete();
      await _settle(tester);

      // Assert
      expect(_restores, 1);
      expect(find.text(_en.nodeLinkUntrustedTitle), findsOneWidget);
    });

    testWidgets('closes the question the first link asked', (tester) async {
      // Arrange — the first link asks before leaving a trade behind.
      final nodes = await _pump(
        tester,
        answers: [
          _target(_trusted, trusted: true),
          _target(_impostor, trusted: false),
        ],
        tradeInProgress: true,
      );
      final question = find.text(
        _en.nodeSwitchConfirmBody('Home node', 'Far node'),
      );
      expect(question, findsOneWidget);

      // Act
      _router.go(AppRoute.nodeLinkPath('another-value'));
      await _settle(tester);

      // Assert
      expect(question, findsNothing);
      expect(nodes.selected, isEmpty);
      expect(find.text(_en.nodeLinkUntrustedTitle), findsOneWidget);
    });
  });

  testWidgets('a failed check falls back to the node the app holds', (
    tester,
  ) async {
    // Act — the switch failed before persisting, and the check failed too.
    await _pump(
      tester,
      answers: [_target(_trusted, trusted: true), Exception('unreadable')],
      failSelect: true,
    );

    // Assert
    expect(_restores, 0);
    expect(find.text(_en.retry), findsOneWidget);
  });

  group('leaving while a switch runs', () {
    testWidgets('the back arrow waits for the restore, then opens Book', (
      tester,
    ) async {
      // Arrange
      final gate = Completer<void>();
      final nodes = await _pump(
        tester,
        answer: _target(_trusted, trusted: true),
        selectGate: gate.future,
      );

      // Act
      await tester.tap(find.byIcon(Icons.arrow_back));
      await _settle(tester);
      final leftEarly = find.text('home').evaluate().isNotEmpty;
      gate.complete();
      await _settle(tester);

      // Assert
      expect(leftEarly, isFalse);
      expect(nodes.selected, [_trusted]);
      expect(_restores, 1);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('the system back waits too, and drops a link that came', (
      tester,
    ) async {
      // Arrange
      final gate = Completer<void>();
      await _pump(
        tester,
        answers: [
          _target(_trusted, trusted: true),
          _target(_impostor, trusted: false),
        ],
        selectGate: gate.future,
      );
      _router.go(AppRoute.nodeLinkPath('another-value'));
      await _settle(tester);

      // Act
      await tester.binding.handlePopRoute();
      await _settle(tester);
      final leftEarly = find.text('home').evaluate().isNotEmpty;
      gate.complete();
      await _settle(tester);

      // Assert
      expect(leftEarly, isFalse);
      expect(_restores, 1);
      expect(find.text('home'), findsOneWidget);
    });
  });

  group('in German at 2x text on a 320 dp screen (DS-A11Y-4)', () {
    for (final (name, answer) in [
      ('the untrusted warning', _target(_impostor, trusted: false)),
      ('the invalid link', Exception('InvalidNodeLink')),
    ]) {
      testWidgets('$name does not overflow', (tester) async {
        // Act
        await _pump(
          tester,
          answer: answer,
          locale: const Locale('de'),
          textScale: 2,
          size: const Size(320, 640),
        );

        // Assert
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('the untrusted actions stay on screen', (tester) async {
      // Act
      await _pump(
        tester,
        answer: _target(_impostor, trusted: false),
        locale: const Locale('de'),
        textScale: 2,
        size: const Size(320, 640),
      );

      // Assert — pinned, so reachable without scrolling.
      final de = lookupAppLocalizations(const Locale('de'));
      expect(find.text(de.nodeLinkBackToBook).hitTestable(), findsOneWidget);
      expect(find.text(de.nodeLinkOpenSettings).hitTestable(), findsOneWidget);
    });
  });
}
