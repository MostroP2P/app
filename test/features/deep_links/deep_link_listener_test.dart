import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/core/app_routes.dart';
import 'package:mostro/features/deep_links/deep_link_listener.dart';
import 'package:mostro/features/walkthrough/providers/first_run_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/provider_harness.dart';

const _link =
    'mostro:e215c07e-b1f9-45b0-9640-0295067ee99a?relays=wss://nos.lol';
const _hex = '82fa8cb978b43c79b2156585bac2c011176a21d2aead6d9f7c575c005be88390';
const _web = 'https://app.mostro.network/#/node?mostro=$_hex';

/// The listener under a container whose first run is [firstRunDone], fed by
/// the returned controller; every destination it opens lands in [opened].
Future<(StreamController<String>, ProviderContainer)> _pump(
  WidgetTester tester,
  List<String> opened, {
  bool firstRunDone = true,
}) async {
  final links = StreamController<String>();
  addTearDown(links.close);
  final container = createContainer(
    overrides: [
      firstRunProvider.overrideWith(
        (ref) => FirstRunNotifier(initialValue: firstRunDone),
      ),
    ],
  );
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: DeepLinkListener(
        links: links.stream,
        open: opened.add,
        child: const SizedBox.shrink(),
      ),
    ),
  );
  // The listener subscribes after the first frame.
  await tester.pump();
  return (links, container);
}

void main() {
  testWidgets('a mostro: link opens the order link screen', (tester) async {
    // Arrange
    final opened = <String>[];
    final (links, _) = await _pump(tester, opened);

    // Act
    links.add(' $_link ');
    await tester.pump();

    // Assert
    expect(opened, [AppRoute.orderLinkPath(_link)]);
  });

  testWidgets('any other link is left alone', (tester) async {
    // Arrange
    final opened = <String>[];
    final (links, _) = await _pump(tester, opened);

    // Act
    links
      ..add('https://mostro.network/app/')
      ..add('nostr:npub1abc');
    await tester.pump();

    // Assert
    expect(opened, isEmpty);
  });

  testWidgets(
    'the same link handed over twice in a row opens once, and again later',
    (tester) async {
      var now = DateTime.utc(2026, 10, 13, 12);
      await withClock(Clock(() => now), () async {
        // Arrange
        final opened = <String>[];
        final (links, _) = await _pump(tester, opened);

        // Act
        links
          ..add(_link)
          ..add(_link);
        await tester.pump();
        now = now.add(DeepLinkListener.duplicateWindow);
        links.add(_link);
        await tester.pump();

        // Assert
        expect(opened, hasLength(2));
      });
    },
  );

  testWidgets('a link that arrives during the first run waits for its end', (
    tester,
  ) async {
    // Arrange
    SharedPreferences.setMockInitialValues({});
    final opened = <String>[];
    final (links, container) = await _pump(tester, opened, firstRunDone: false);
    links.add(_link);
    await tester.pump();
    expect(opened, isEmpty, reason: 'the router would bounce it');

    // Act
    await container.read(firstRunProvider.notifier).markFirstRunComplete();
    await tester.pump();

    // Assert
    expect(opened, [AppRoute.orderLinkPath(_link)]);
  });

  // Where each link goes: a node link at once, anything else on the host to
  // Book, a foreign address nowhere.
  final nodePath = AppRoute.nodeLinkPath(_hex);
  for (final (link, destinations) in <(String, List<String>)>[
    (_web, [nodePath]),
    ('mostro:node?mostro=$_hex', [nodePath]),
    ('https://app.mostro.network/', [AppRoute.home]),
    ('https://app.mostro.network/#/pay_invoice/e215c07e', [AppRoute.home]),
    (
      'https://app.mostro.network/#/node?mostro=$_hex&mostro=$_hex',
      [AppRoute.home],
    ),
    ('mostro:node', [AppRoute.home]),
    ('http://app.mostro.network/#/node?mostro=$_hex', []),
    ('https://mostro.network/app/#/node?mostro=$_hex', []),
    ('https://app.mostro.network@evil.example/#/node?mostro=$_hex', []),
  ]) {
    testWidgets('$link opens $destinations', (tester) async {
      final opened = <String>[];
      final (links, _) = await _pump(tester, opened);

      links.add(link);
      await tester.pump();

      expect(opened, destinations);
    });
  }

  testWidgets('before the first run a node link goes at once, kept by the '
      'redirect; Book and an order link wait', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final opened = <String>[];
    final (links, container) = await _pump(tester, opened, firstRunDone: false);

    links
      ..add(_link)
      ..add('https://app.mostro.network/')
      ..add(_web);
    await tester.pump();
    final node = Uri.parse(opened.single);
    expect(opened.single, nodePath);
    expect(
      firstRunRedirect(
        done: false,
        location: node.path,
        query: node.queryParameters,
      ),
      AppRoute.walkthroughPath(nodeLink: _hex),
    );

    await container.read(firstRunProvider.notifier).markFirstRunComplete();
    await tester.pump();
    expect(opened, [nodePath, AppRoute.orderLinkPath(_link)]);
  });

  testWidgets('a node link twice within the window opens once, and again '
      'after it; a different link in between still opens', (tester) async {
    var now = DateTime.utc(2026, 10, 13, 12);
    await withClock(Clock(() => now), () async {
      final opened = <String>[];
      final (links, _) = await _pump(tester, opened);
      const other =
          'npub10xlxvlhemja6c4dqv22uapctqupfhlxm9h8z3k2e72q4k9hcz7vqpkge6d';

      links
        ..add(_web)
        ..add(_web)
        ..add('mostro:node?mostro=$other');
      await tester.pump();
      now = now.add(
        DeepLinkListener.duplicateWindow - const Duration(milliseconds: 1),
      );
      links.add('mostro:node?mostro=$other');
      await tester.pump();
      expect(opened, hasLength(2));
      now = now.add(const Duration(milliseconds: 1));
      links.add('mostro:node?mostro=$other');
      await tester.pump();

      expect(opened, hasLength(3));
    });
  });
}
