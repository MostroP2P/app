@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/release/release_notes.dart';

/// Guards `.github/workflows/release.yml` (docs/RELEASING.md).
///
/// The workflow only runs when a maintainer pushes a release tag, so nothing
/// exercises it on a pull request. These checks hold the properties whose loss
/// would only show in a published release: an APK users cannot update, a
/// download link that 404s, a version the app does not report.
void main() {
  final release = File('.github/workflows/release.yml').readAsStringSync();

  /// A job's block: from its key to the next top-level job, or EOF.
  String job(String name) {
    final start = release.indexOf('\n  $name:\n');
    expect(start, greaterThanOrEqualTo(0), reason: 'no `$name` job');
    final next = RegExp(r'\n  [a-z][a-z0-9_-]*:\n')
        .allMatches(release, start + 1)
        .map((m) => m.start)
        .firstWhere((i) => i > start, orElse: () => release.length);
    return release.substring(start, next);
  }

  group('release trigger', () {
    test('is a pushed vMAJOR.MINOR.PATCH tag and nothing else', () {
      // Act
      final trigger = release.substring(
        release.indexOf('\non:\n'),
        release.indexOf('\npermissions:'),
      );

      // Assert — a branch push or a PR must never publish a release.
      expect(trigger, contains('tags:'));
      expect(trigger, contains('- "v[0-9]+.[0-9]+.[0-9]+"'));
      expect(trigger, isNot(contains('branches')));
      expect(trigger, isNot(contains('pull_request')));
    });

    test('write access is granted per job, not workflow-wide', () {
      // Act
      final topLevel = release.substring(
        release.indexOf('\npermissions:'),
        release.indexOf('\njobs:'),
      );

      // Assert — the android job handles the signing key and needs no token.
      expect(topLevel, contains('contents: read'));
      expect(topLevel, isNot(contains('write')));
      expect(job('android'), isNot(contains('contents: write')));
    });
  });

  group('release android job', () {
    test('builds one APK per ABI, for v7 and v8 only', () {
      // Arrange
      final android = job('android');

      // Assert
      final build = RegExp(
        r'flutter build apk --release --split-per-abi[^#]*?'
        r'--target-platform android-arm,android-arm64\b',
      );
      expect(build.hasMatch(android), isTrue);
    });

    test('builds the app bundle for Play Console with the same key', () {
      // Arrange
      final android = job('android');

      // Assert — the .aab is what the Play Console takes; a build signed by
      // another key than the APKs would be rejected as a different app.
      expect(android, contains('flutter build appbundle --release'));
      expect(android, contains(r'dist/mostro-$TAG.aab'));
      expect(android, contains('jarsigner -verify'));
      expect(android, contains('dist/*.aab'));
    });

    test('refuses to publish an APK signed with the debug key', () {
      // Arrange
      final android = job('android');

      // Assert — build.gradle.kts falls back to the debug key when
      // key.properties is missing, and Android never lets a later release
      // with another certificate install over such an APK.
      expect(android, contains('Check signing secrets'));
      expect(android, contains("grep -q 'CN=Android Debug'"));
    });

    test('uploads the file names the release notes link to', () {
      // Arrange
      final android = job('android');
      final body =
          ReleaseNotes.build(
            tag: 'v9.9.9',
            previousTag: null,
            repository: 'MostroP2P/app',
            date: DateTime.utc(2026),
            commits: const [],
            pullRequests: const [],
          ).renderReleaseBody();

      // Assert
      expect(android, contains('for abi in armeabi-v7a arm64-v8a; do'));
      expect(android, contains(r'apk="dist/mostro-$TAG-$abi.apk"'));
      expect(android, contains('name: asset-android'));
      for (final abi in ['armeabi-v7a', 'arm64-v8a']) {
        expect(
          body,
          contains('/releases/download/v9.9.9/mostro-v9.9.9-$abi.apk'),
        );
      }
    });

    test('uses the same Flutter as CI', () {
      // Arrange
      final ci = File('.github/workflows/ci.yml').readAsStringSync();
      final pin = RegExp(r'FLUTTER_VERSION: "([^"]+)"');

      // Assert
      expect(pin.firstMatch(release)?.group(1), pin.firstMatch(ci)?.group(1));
    });
  });

  group('release desktop and iOS builds', () {
    final builds =
        File('.github/workflows/release-builds.yml').readAsStringSync();

    test('upload the file names the release notes link to', () {
      // Arrange — the workflow spells names with its $TAG variable.
      final names = releaseAssetNames(r'$TAG');

      // Assert
      for (final platform in ['linux', 'macos', 'ios']) {
        expect(builds, contains('dist/${names[platform]}'), reason: platform);
      }
      // PowerShell reads the same variable as $env:TAG.
      expect(
        builds,
        contains('dist/${releaseAssetNames(r'$env:TAG')['windows']}'),
      );
    });

    test('the release and the dry run build through the same workflow', () {
      // Arrange
      final dryRun =
          File('.github/workflows/release-dry-run.yml').readAsStringSync();
      const call = 'uses: ./.github/workflows/release-builds.yml';

      // Assert — a build defined in a caller is a build the dry run skips.
      expect(job('builds'), contains(call));
      expect(dryRun, contains(call));
      expect(release, isNot(contains('flutter build linux')));
      expect(release, isNot(contains('flutter build macos')));
    });

    test('the dry run cannot publish or reach a secret', () {
      // Arrange
      final dryRun =
          File('.github/workflows/release-dry-run.yml').readAsStringSync();

      // Assert
      expect(dryRun, isNot(contains('write')));
      expect(dryRun, isNot(contains('secrets')));
      expect(builds, isNot(contains('secrets')));
      expect(builds, isNot(contains('write')));
    });

    test('a failed desktop build does not hold the APKs back', () {
      // Arrange
      final publish = job('publish');

      // Assert — publish waits for the builds but only requires android, and
      // renders the notes for the assets that exist.
      expect(publish, contains('needs: [prepare, android, builds]'));
      expect(publish, contains("needs.android.result == 'success'"));
      expect(publish, isNot(contains('needs.builds.result')));
      expect(publish, contains('--assets-dir dist'));
      expect(publish, contains('pattern: asset-*'));
    });

    test('uses the same Flutter as CI', () {
      // Arrange
      final ci = File('.github/workflows/ci.yml').readAsStringSync();
      final pin = RegExp(r'FLUTTER_VERSION: "([^"]+)"');

      // Assert
      expect(pin.firstMatch(builds)?.group(1), pin.firstMatch(ci)?.group(1));
    });

    test('the macOS app is packaged with ditto, not zip', () {
      // Assert — zip flattens the framework symlinks of an .app bundle and
      // drops the signature's extended attributes; the app no longer opens.
      final macos = builds.substring(
        builds.indexOf('\n  macos:\n'),
        builds.indexOf('\n  ios:\n'),
      );
      expect(macos, contains('ditto -c -k --sequesterRsrc --keepParent'));
      expect(RegExp(r'^\s+zip\s', multiLine: true).hasMatch(macos), isFalse);
    });
  });

  group('release zapstore job', () {
    test('runs only once the GitHub release is published', () {
      // Arrange
      final zapstore = job('zapstore');

      // Assert — zsp reads the APK from the latest GitHub release, so it has
      // nothing to publish until that release exists.
      expect(zapstore, contains('needs: [prepare, publish]'));
      expect(zapstore, contains("needs.publish.result == 'success'"));
    });

    test('publishes only while its tag is the latest GitHub release', () {
      // Arrange
      final zapstore = job('zapstore');

      // Assert — zsp always takes the latest release, so a re-run of an older
      // tag would list the newest APK with the older tag's zapstore.yaml.
      expect(zapstore, contains('gh release view --json tagName'));
      expect(zapstore, contains(r'TAG: ${{ needs.prepare.outputs.tag }}'));
      expect(zapstore, contains(r'if [ "$latest" = "$TAG" ]; then'));
      expect(zapstore, contains(r'echo "publish=true" >> "$GITHUB_OUTPUT"'));
      expect(zapstore, contains(r'echo "publish=false" >> "$GITHUB_OUTPUT"'));
      expect(
        zapstore.split("if: steps.latest.outputs.publish == 'true'").length - 1,
        6,
        reason:
            'the secret check, installing and running zsp, and the three '
            'steps that copy the release event wait for it',
      );
    });

    test('copies the release event to the default relays after zsp', () {
      // Arrange
      final zapstore = job('zapstore');

      // Assert — the app looks for the event on its own relays, and zsp
      // writes it to Zapstore's only (specs/007-update-notice §6).
      final publish = zapstore.indexOf('run: zsp publish');
      final copy = zapstore.indexOf(
        r'run: node tool/release/copy_release_event.mjs "$TAG"',
      );
      expect(publish, isNonNegative);
      expect(copy, greaterThan(publish));
      expect(File('tool/release/copy_release_event.mjs').existsSync(), isTrue);
    });

    test(
      'a relay that refuses the release event does not fail the release',
      () {
        // Arrange
        final zapstore = job('zapstore');
        final copy = zapstore.substring(
          zapstore.indexOf(
            'name: Copy the release event to the default relays',
          ),
        );

        // Assert — the app reads Zapstore's relay too, so the copy is a
        // convenience; and it is already signed, so the step gets no secret.
        expect(copy, contains('continue-on-error: true'));
        expect(copy, isNot(contains('secrets.')));
      },
    );

    test('a Node that cannot be set up does not fail the release', () {
      // Arrange
      final zapstore = job('zapstore');
      final setup = zapstore.substring(
        zapstore.indexOf('name: Set up Node'),
        zapstore.indexOf('name: Warn that the release event was not copied'),
      );

      // Assert — zsp has published by then: the setup is tolerated, and the
      // copy runs only when it worked.
      expect(setup, contains('id: node'));
      expect(setup, contains('continue-on-error: true'));
      expect(zapstore, contains("steps.node.outcome != 'success'"));
      expect(
        zapstore,
        contains(
          "if: steps.latest.outputs.publish == 'true' && "
          "steps.node.outcome == 'success'\n"
          '        continue-on-error: true',
        ),
      );
    });

    test('the copy reads the relays, the publisher and the app id it uses', () {
      // Act
      final script =
          File('tool/release/copy_release_event.mjs').readAsStringSync();

      // Assert — one list of relays, one key, one app id in the repository:
      // the script reads them from where the app defines them.
      expect(script, contains("read('rust/src/config.rs')"));
      expect(script, contains("read('zapstore.yaml')"));
      expect(script, contains("read('rust/src/nostr/app_update.rs')"));
      expect(
        File('rust/src/config.rs').readAsStringSync(),
        contains('pub const DEFAULT_RELAYS: &[&str] = &['),
      );
      expect(
        File('rust/src/nostr/app_update.rs').readAsStringSync(),
        contains('pub const APP_ID: &str = "foundation.mostro.app";'),
      );
    });

    test('a skipped re-run does not need the secret', () {
      // Arrange
      final zapstore = job('zapstore');

      // Assert — a re-run of an older tag is skipped with a warning, even
      // when ZAPSTORE_SIGN_WITH is missing.
      expect(
        zapstore.indexOf('name: Check this is the latest release'),
        lessThan(zapstore.indexOf('name: Check Zapstore secret')),
      );
    });

    test('zapstore.yaml names the publisher, so zsp refuses another key', () {
      // Act
      final config = File('zapstore.yaml').readAsStringSync();

      // Assert — the listing and its certificate proof belong to this key; any
      // other would publish a second, unrelated Mostro.
      expect(
        config,
        contains(
          'pubkey: '
          'npub1m0str0kss9282qw6mlslgrdgagw8n63qy9qagtv26ar0p7k282dqx30dna',
        ),
      );
    });

    test(
      'sees the signing key only from a release tag, with no write token',
      () {
        // Arrange
        final zapstore = job('zapstore');

        // Assert — the key signs as Mostro on Zapstore: it lives in the
        // `release` environment, which admits only `v*.*.*` tags.
        expect(zapstore, contains('environment: release'));
        expect(zapstore, isNot(contains(': write')));
        expect(
          release.split('secrets.ZAPSTORE_SIGN_WITH').length - 1,
          zapstore.split('secrets.ZAPSTORE_SIGN_WITH').length - 1,
          reason: 'only the zapstore job may read ZAPSTORE_SIGN_WITH',
        );
      },
    );

    test('runs a pinned zsp, checked against its checksum', () {
      // Arrange
      final zapstore = job('zapstore');

      // Assert — the binary runs with the key in its environment.
      expect(
        RegExp(r'ZSP_VERSION: "\d+\.\d+\.\d+"').hasMatch(zapstore),
        isTrue,
      );
      expect(RegExp(r'ZSP_SHA256: "[0-9a-f]{64}"').hasMatch(zapstore), isTrue);
      expect(zapstore, contains('sha256sum --check --strict'));
    });

    test('hands the key to zsp through the environment, never argv', () {
      // Arrange
      final zapstore = job('zapstore');

      // Assert
      expect(
        zapstore,
        contains(r'SIGN_WITH: ${{ secrets.ZAPSTORE_SIGN_WITH }}'),
      );
      expect(zapstore, contains('run: zsp publish --quiet zapstore.yaml\n'));
      expect(RegExp(r'\$\{?SIGN_WITH\b').hasMatch(zapstore), isFalse);
    });

    test('does not hold back the changelog PR', () {
      // Assert — the GitHub release is out either way; CHANGELOG.md records
      // it whether or not Zapstore took it.
      expect(job('changelog'), contains('needs: [prepare, publish]'));
    });
  });

  group('macOS sandbox', () {
    test('lets the app open outgoing connections', () {
      // Assert — the app is sandboxed, and a sandboxed app without this
      // entitlement cannot reach a single relay. It builds and launches fine.
      for (final name in ['Release', 'DebugProfile']) {
        final entitlements =
            File('macos/Runner/$name.entitlements').readAsStringSync();
        expect(
          entitlements,
          contains('<key>com.apple.security.network.client</key>'),
          reason: name,
        );
      }
    });
  });

  group('android signing configuration', () {
    test('key.properties and keystores are never committed', () {
      // Act
      final ignore = File('android/.gitignore').readAsStringSync();

      // Assert
      expect(ignore, contains('key.properties'));
      expect(ignore, contains('**/*.jks'));
    });

    test('ndk.abiFilters is not set for a split-per-abi build', () {
      // Act
      final gradle = File('android/app/build.gradle.kts').readAsStringSync();

      // Assert — AGP fails the build with "Conflicting configuration" when
      // both are present, which only the release workflow would run into.
      final guard = gradle.indexOf('findProperty("split-per-abi")');
      expect(guard, greaterThanOrEqualTo(0));
      expect(guard, lessThan(gradle.indexOf('abiFilters +=')));
    });
  });

  group('app version', () {
    test('pubspec.yaml and rust/Cargo.toml declare the same version', () {
      // Arrange
      final pubspec = File('pubspec.yaml').readAsStringSync();
      final cargo = File('rust/Cargo.toml').readAsStringSync();

      // Act
      final dart = RegExp(
        r'^version: ([0-9.]+)',
        multiLine: true,
      ).firstMatch(pubspec)?.group(1);
      final rust = RegExp(
        r'^version = "([0-9.]+)"',
        multiLine: true,
      ).firstMatch(cargo)?.group(1);

      // Assert — the About screen reports the Rust one, the release workflow
      // checks a tag against both; scripts/bump-version.sh moves them together.
      expect(dart, isNotNull);
      expect(dart, rust);
    });
  });
}
