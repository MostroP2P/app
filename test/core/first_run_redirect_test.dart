import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/core/app_routes.dart';

void main() {
  group('firstRunRedirect', () {
    test('sends every other route to the walkthrough until the first run '
        'is complete', () {
      expect(
        firstRunRedirect(done: false, location: AppRoute.home),
        AppRoute.walkthrough,
      );
    });

    test('lets both first-run routes through until it is complete', () {
      for (final location in [AppRoute.walkthrough, AppRoute.chooseNode]) {
        expect(
          firstRunRedirect(done: false, location: location),
          isNull,
          reason: location,
        );
      }
    });

    test('keeps a node link through the walkthrough until it is complete', () {
      expect(
        firstRunRedirect(
          done: false,
          location: AppRoute.nodeLink,
          query: const {'mostro': 'npub1x'},
        ),
        AppRoute.walkthroughPath(nodeLink: 'npub1x'),
      );
      expect(
        AppRoute.walkthroughPath(nodeLink: 'npub1x'),
        '/walkthrough?mostro=npub1x',
      );
      expect(
        firstRunRedirect(done: false, location: AppRoute.nodeLink),
        AppRoute.walkthrough,
      );
    });

    test('leaves a node link alone once complete', () {
      expect(
        firstRunRedirect(
          done: true,
          location: AppRoute.nodeLink,
          query: const {'mostro': 'npub1x'},
        ),
        isNull,
      );
    });

    test('sends a completed user who reaches the node choice home', () {
      // A deep link must not switch nodes past the trade-in-progress warning
      // of the Settings selector.
      expect(
        firstRunRedirect(done: true, location: AppRoute.chooseNode),
        AppRoute.home,
      );
    });

    test('leaves every other route alone once complete', () {
      expect(firstRunRedirect(done: true, location: AppRoute.home), isNull);
      expect(
        firstRunRedirect(done: true, location: AppRoute.walkthrough),
        isNull,
      );
    });
  });
}
