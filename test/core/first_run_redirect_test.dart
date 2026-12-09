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

    test('lets the account import through until the first run is complete '
        '(#958)', () {
      // A user moving from the old web address lands here before any
      // walkthrough: importing is how their first run ends.
      expect(firstRunRedirect(done: false, location: AppRoute.migrate), isNull);
    });

    test('sends a completed user who reaches the import to Account, with its '
        'import open (#958)', () {
      // The identity is then a real one, maybe with trades: replacing it
      // goes through Account, which warns about what would be lost.
      expect(
        firstRunRedirect(done: true, location: AppRoute.migrate),
        AppRoute.keyManagementImport,
      );
      expect(AppRoute.keyManagementImport, '/key_management?import=1');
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
