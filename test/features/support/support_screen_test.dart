import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_ids.dart';
import 'package:mostro/core/mostro_defaults.dart';
import 'package:mostro/features/about/providers/mostro_node_provider.dart';
import 'package:mostro/features/about/widgets/about_widgets.dart';
import 'package:mostro/features/settings/providers/mostro_nodes_provider.dart';
import 'package:mostro/features/support/providers/support_provider.dart';
import 'package:mostro/features/support/screens/support_screen.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/src/rust/api/support.dart';
import 'package:mostro/src/rust/api/types.dart';

import '../../support/provider_harness.dart';

const _cuba =
    '00000235a3e904cfe1213a8a54d6f1ec1bef7cc6bfaabd6193e82931ccf1366a';
const _stranger =
    '79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798';

const _general = [
  SupportLink(kind: SupportLinkKind.telegram, url: 'https://t.me/MostroP2P'),
  SupportLink(kind: SupportLinkKind.x, url: 'https://x.com/MostroP2P'),
];

class _Nodes extends MostroNodesNotifier {
  @override
  Future<List<MostroNodeEntry>> build() async => [
    const MostroNodeEntry(
      pubkey: _cuba,
      region: '🇨🇺 Cuba',
      isTrusted: true,
      isActive: true,
      name: 'Kmbalache',
      picture: null,
      about: null,
      website: null,
    ),
  ];

  @override
  Future<void> refreshMetadata() async {}
}

/// The URLs the screen asked the platform to open.
final _launched = <String>[];

Future<void> _pump(
  WidgetTester tester, {
  required String active,
  required List<SupportLink> nodeLinks,
  bool unlisted = false,
  double textScale = 1,
  Locale locale = const Locale('en'),
}) async {
  final container = createContainer(
    overrides: [
      activeMostroPubkeyProvider.overrideWith((ref) => active),
      mostroNodesProvider.overrideWith(_Nodes.new),
      supportInfoProvider.overrideWith(
        (ref) async => SupportInfo(
          general: _general,
          nodeLinks: nodeLinks,
          nodeIsUnlisted: unlisted,
        ),
      ),
    ],
  );
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: buildDarkTheme(),
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        builder:
            (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(textScale)),
              child: child!,
            ),
        home: const SupportScreen(),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

Finder _byId(String id) => find.bySemanticsIdentifier(id);

const _simplexUrl =
    'https://smp4.simplex.im/g#iK1XkR7PQtCnzgB8qD0x0n00wxMbXP6qD7854xp6EXE';

/// A community with every kind of channel, each with a long link.
const _manyLinks = [
  SupportLink(
    kind: SupportLinkKind.telegram,
    url: 'https://t.me/a_community_with_a_long_name',
  ),
  SupportLink(
    kind: SupportLinkKind.x,
    url: 'https://x.com/a_community_with_a_long_name',
  ),
  SupportLink(
    kind: SupportLinkKind.instagram,
    url: 'https://instagram.com/a_community_with_a_long_name',
  ),
  SupportLink(
    kind: SupportLinkKind.tikTok,
    url: 'https://tiktok.com/@a_community_with_a_long_name',
  ),
  SupportLink(
    kind: SupportLinkKind.discord,
    url: 'https://discord.gg/acommunitywithalongname',
  ),
  SupportLink(kind: SupportLinkKind.simpleX, url: _simplexUrl),
  SupportLink(
    kind: SupportLinkKind.website,
    url: 'https://a-community-with-a-long-name.example.org/support',
  ),
];

/// Whether Mostro's block stays put while the community scrolls.
bool _headPinned() =>
    find
        .ancestor(
          of: find.text('Mostro support'),
          matching: find.byType(Scrollable),
        )
        .evaluate()
        .isEmpty;

Future<void> _setScreen(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  setUp(() {
    _launched.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/url_launcher'),
          (call) async {
            if (call.method == 'launch') {
              _launched.add((call.arguments as Map)['url'] as String);
              return true;
            }
            if (call.method == 'canLaunch') return true;
            return null;
          },
        );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/url_launcher'),
          null,
        );
  });

  testWidgets("a trusted community shows Mostro's channels and its own, "
      'under the name the node selector uses', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pump(
      tester,
      active: _cuba,
      nodeLinks: const [
        SupportLink(
          kind: SupportLinkKind.telegram,
          url: 'https://t.me/Cuba_Bitcoin',
        ),
        SupportLink(
          kind: SupportLinkKind.website,
          url: 'https://cubabitcoin.org/kmbalache/',
        ),
      ],
    );

    expect(find.text('Mostro support'), findsOneWidget);
    expect(
      find.text(
        "Mostro's general support channels, which also cover its own node. "
        'Each community is independent and gives support on its own channels.',
      ),
      findsOneWidget,
    );
    expect(find.text('t.me/MostroP2P'), findsOneWidget);
    expect(find.text('x.com/MostroP2P'), findsOneWidget);
    expect(find.text('Kmbalache 🇨🇺'), findsOneWidget);
    expect(find.text("Support from your node's community"), findsOneWidget);
    // The link written out, not hidden behind a label.
    expect(find.text('t.me/Cuba_Bitcoin'), findsOneWidget);
    expect(find.text('cubabitcoin.org/kmbalache'), findsOneWidget);
    expect(_byId(AutomationIds.supportGeneralLink('telegram')), findsOneWidget);
    expect(_byId(AutomationIds.supportGeneralLink('x')), findsOneWidget);
    expect(_byId(AutomationIds.supportNodeLink('telegram')), findsOneWidget);
    expect(_byId(AutomationIds.supportNodeLink('website')), findsOneWidget);
    expect(_byId(AutomationIds.supportNoNodeChannels), findsNothing);
    // Telegram and X (general), Telegram (node); the website is the globe.
    expect(find.byType(SvgPicture), findsNWidgets(3));
    expect(find.byIcon(Icons.language_rounded), findsOneWidget);
    semantics.dispose();
  });

  testWidgets("the default node is supported by Mostro's channels, with "
      'no note', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester, active: defaultMostroPubkey, nodeLinks: const []);

    expect(find.text('t.me/MostroP2P'), findsOneWidget);
    expect(find.text('x.com/MostroP2P'), findsOneWidget);
    expect(_byId(AutomationIds.supportNoNodeChannels), findsNothing);
    expect(find.byType(AboutNote), findsNothing);
    semantics.dispose();
  });

  testWidgets("a node added by hand gets Mostro's channels and the note", (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester, active: _stranger, nodeLinks: const [], unlisted: true);

    expect(find.text('t.me/MostroP2P'), findsOneWidget);
    expect(_byId(AutomationIds.supportNoNodeChannels), findsOneWidget);
    expect(
      find.text(
        'The app knows no support channels for this node. '
        'Ask Mostro support above.',
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });

  testWidgets('a row says what it opens to a screen reader', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pump(
      tester,
      active: _cuba,
      nodeLinks: const [
        SupportLink(
          kind: SupportLinkKind.website,
          url: 'https://cubabitcoin.org/kmbalache/',
        ),
      ],
    );

    expect(
      tester.getSemantics(_byId(AutomationIds.supportGeneralLink('telegram'))),
      isSemantics(
        isLink: true,
        hasTapAction: true,
        label: 'Telegram, t.me/MostroP2P',
      ),
    );
    expect(
      tester.getSemantics(_byId(AutomationIds.supportNodeLink('website'))),
      isSemantics(
        isLink: true,
        hasTapAction: true,
        label: 'Website, cubabitcoin.org/kmbalache',
      ),
    );

    // A screen reader's activation opens the link.
    tester.semantics.tap(
      find.semantics.byLabel('Website, cubabitcoin.org/kmbalache'),
    );
    await tester.pump();
    expect(_launched, ['https://cubabitcoin.org/kmbalache/']);
    semantics.dispose();
  });

  testWidgets('every link is a target of at least 48 x 48', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester, active: _cuba, nodeLinks: _manyLinks);
    await tester.pump();

    for (final id in [
      AutomationIds.supportGeneralLink('telegram'),
      AutomationIds.supportGeneralLink('x'),
      for (final link in _manyLinks)
        AutomationIds.supportNodeLink(link.kind.name),
    ]) {
      final size = tester.getSize(_byId(id));
      expect(size.width, greaterThanOrEqualTo(48), reason: id);
      expect(size.height, greaterThanOrEqualTo(48), reason: id);
    }
    semantics.dispose();
  });

  testWidgets('tapping a row opens its full URL', (tester) async {
    await _pump(
      tester,
      active: _cuba,
      nodeLinks: const [
        SupportLink(
          kind: SupportLinkKind.telegram,
          url: 'https://t.me/Cuba_Bitcoin',
        ),
      ],
    );

    await tester.tap(find.text('t.me/Cuba_Bitcoin'));
    await tester.pump();

    expect(_launched, ['https://t.me/Cuba_Bitcoin']);
  });

  testWidgets('a SimpleX invitation shows and speaks only its server, and '
      'opens whole', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pump(
      tester,
      active: _cuba,
      nodeLinks: const [
        SupportLink(kind: SupportLinkKind.simpleX, url: _simplexUrl),
      ],
    );

    expect(
      tester.getSemantics(_byId(AutomationIds.supportNodeLink('simpleX'))),
      isSemantics(
        isLink: true,
        hasTapAction: true,
        label: 'SimpleX, smp4.simplex.im',
      ),
    );
    await tester.tap(find.text('smp4.simplex.im'));
    await tester.pump();

    expect(_launched, [_simplexUrl]);
    semantics.dispose();
  });

  test('every logo kind has its bundled asset; the website has none', () {
    for (final kind in SupportLinkKind.values) {
      final asset = supportLogoAsset(kind);
      if (kind == SupportLinkKind.website) {
        expect(asset, isNull);
      } else {
        expect(asset, startsWith('assets/images/support/'), reason: '$kind');
      }
    }
  });

  test('a link is shown without scheme, www or trailing slash', () {
    expect(
      displayedSupportUrl('https://t.me/Cuba_Bitcoin'),
      't.me/Cuba_Bitcoin',
    );
    expect(
      displayedSupportUrl('https://www.instagram.com/bitcoinparaguay/'),
      'instagram.com/bitcoinparaguay',
    );
    expect(displayedSupportUrl('https://lacrypta.ar/'), 'lacrypta.ar');
  });

  testWidgets('on a phone, Mostro stays pinned and the community scrolls '
      'to its last link', (tester) async {
    await _setScreen(tester, const Size(393, 873));
    await _pump(tester, active: _cuba, nodeLinks: _manyLinks);
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(_headPinned(), isTrue);
    final last = find.text('a-community-with-a-long-name.example.org/support');
    await tester.dragUntilVisible(
      last,
      find.byType(Scrollable).first,
      const Offset(0, -100),
    );
    expect(tester.getRect(last).bottom, lessThanOrEqualTo(873));
  });

  testWidgets('with large text on a small screen, everything scrolls and '
      'nothing overflows', (tester) async {
    await _setScreen(tester, const Size(320, 568));
    await _pump(tester, active: _cuba, nodeLinks: _manyLinks, textScale: 2);
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(_headPinned(), isFalse);
    final last = find.text('a-community-with-a-long-name.example.org/support');
    await tester.dragUntilVisible(
      last,
      find.byType(Scrollable).first,
      const Offset(0, -100),
    );
    expect(tester.takeException(), isNull);
    expect(tester.getRect(last).bottom, lessThanOrEqualTo(568));
  });

  testWidgets('in German at 320 dp wide with 2x text, nothing overflows', (
    tester,
  ) async {
    await _setScreen(tester, const Size(320, 568));
    await _pump(
      tester,
      active: _cuba,
      nodeLinks: _manyLinks,
      textScale: 2,
      locale: const Locale('de'),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.text('Mostro-Support'), findsOneWidget);
    expect(find.text('Support der Community deines Nodes'), findsOneWidget);
    final last = find.text('a-community-with-a-long-name.example.org/support');
    await tester.dragUntilVisible(
      last,
      find.byType(Scrollable).first,
      const Offset(0, -100),
    );
    expect(tester.takeException(), isNull);
    expect(tester.getRect(last).bottom, lessThanOrEqualTo(568));
  });
}
