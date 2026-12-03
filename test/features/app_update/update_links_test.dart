import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/core/install_source.dart';
import 'package:mostro/features/app_update/update_links.dart';
import 'package:mostro/src/rust/api/app_update.dart';

import '../../../tool/release/downloads.dart';

/// specs/007-update-notice §5: where the notice sends each install.
void main() {
  const version = '2.2.0';
  final releasePage = UpdateLink(
    UpdateSource.releasePage,
    Uri.parse('https://github.com/MostroP2P/app/releases/tag/v2.2.0'),
  );
  final zapstore = UpdateLink(
    UpdateSource.zapstore,
    Uri.parse('https://zapstore.dev/apps/foundation.mostro.app'),
  );
  UpdateLink apk(String file) => UpdateLink(
    UpdateSource.apk,
    Uri.parse(
      'https://github.com/MostroP2P/app/releases/download/v2.2.0/$file',
    ),
  );

  test('an app Zapstore installed goes to Zapstore first', () {
    final links = updateLinksFor(
      version: version,
      abi: AndroidAbi.arm64V8A,
      installer: zapstorePackage,
    );

    expect(links.primary, zapstore);
    expect(links.others, [releasePage]);
  });

  test('a 64-bit APK from anywhere else gets its own APK', () {
    for (final installer in [null, 'com.google.android.packageinstaller']) {
      final links = updateLinksFor(
        version: version,
        abi: AndroidAbi.arm64V8A,
        installer: installer,
      );

      expect(links.primary, apk('mostro-v2.2.0-arm64-v8a.apk'));
      expect(links.others, [releasePage, zapstore]);
    }
  });

  test('a 32-bit APK is never sent to Zapstore, which does not list it', () {
    for (final installer in [null, zapstorePackage]) {
      final links = updateLinksFor(
        version: version,
        abi: AndroidAbi.armeabiV7A,
        installer: installer,
      );

      expect(links.primary, apk('mostro-v2.2.0-armeabi-v7a.apk'));
      expect(links.others, [releasePage]);
    }
  });

  test('a build that is not an Android APK gets the release page', () {
    final links = updateLinksFor(version: version, abi: null, installer: null);

    expect(links.primary, releasePage);
    expect(links.others, isEmpty);
  });

  test('the release page is always offered', () {
    for (final abi in [null, ...AndroidAbi.values]) {
      for (final installer in [null, zapstorePackage]) {
        final links = updateLinksFor(
          version: version,
          abi: abi,
          installer: installer,
        );

        expect(links.all, contains(releasePage), reason: '$abi $installer');
      }
    }
  });

  test('the APK names are the ones a release uploads', () {
    final uploaded = releaseAssetNames('v$version');

    expect(
      apkAssetName(version, AndroidAbi.arm64V8A),
      uploaded['android-v8'],
    );
    expect(
      apkAssetName(version, AndroidAbi.armeabiV7A),
      uploaded['android-v7'],
    );
  });
}
