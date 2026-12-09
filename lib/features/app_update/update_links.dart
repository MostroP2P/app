import 'package:mostro/core/install_source.dart';
import 'package:mostro/src/rust/api/app_update.dart';

/// Where an update can be fetched from.
enum UpdateSource {
  /// The app's page on Zapstore.
  zapstore,

  /// The APK built for this device, straight from the GitHub release.
  apk,

  /// The release's own page on GitHub, with every file of it.
  releasePage,
}

/// One place to update from, and the address it opens.
class UpdateLink {
  const UpdateLink(this.source, this.url);

  final UpdateSource source;
  final Uri url;

  @override
  bool operator ==(Object other) =>
      other is UpdateLink && other.source == source && other.url == url;

  @override
  int get hashCode => Object.hash(source, url);

  @override
  String toString() => 'UpdateLink($source, $url)';
}

/// What the update notice offers: the one place suggested for this install,
/// then the others. The release page is always among them.
class UpdateLinks {
  const UpdateLinks({required this.primary, this.others = const []});

  final UpdateLink primary;
  final List<UpdateLink> others;

  List<UpdateLink> get all => [primary, ...others];
}

const _repository = 'https://github.com/MostroP2P/app';

/// The app's page on Zapstore: a verified app link, so it opens Zapstore
/// when it is installed and its website otherwise.
final zapstoreAppUrl = Uri.parse(
  'https://zapstore.dev/apps/foundation.mostro.app',
);

/// The page of release [version]. It does not depend on any file's name, so
/// it is the link that still works if the files are ever renamed.
Uri releasePageUrl(String version) =>
    Uri.parse('$_repository/releases/tag/v$version');

/// The name a release gives the APK of [abi]
/// (`tool/release/downloads.dart`; a test holds the two equal).
String apkAssetName(String version, AndroidAbi abi) => switch (abi) {
  AndroidAbi.arm64V8A => 'mostro-v$version-arm64-v8a.apk',
  AndroidAbi.armeabiV7A => 'mostro-v$version-armeabi-v7a.apk',
};

/// The APK of [abi] in release [version].
Uri apkUrl(String version, AndroidAbi abi) => Uri.parse(
  '$_repository/releases/download/v$version/${apkAssetName(version, abi)}',
);

/// The links for an update to [version].
///
/// [abi] is the APK this build is, or null off Android and on an Android
/// build no release ships. [installer] is the package that installed the app
/// (`installerPackage`). Every address is built here: nothing in it comes
/// from a relay but the version, which Rust has checked is digits and dots.
UpdateLinks updateLinksFor({
  required String version,
  required AndroidAbi? abi,
  required String? installer,
}) {
  final releasePage = UpdateLink(
    UpdateSource.releasePage,
    releasePageUrl(version),
  );
  final zapstore = UpdateLink(UpdateSource.zapstore, zapstoreAppUrl);
  return switch (abi) {
    // Desktop, iOS, or an Android build without an APK of its own.
    null => UpdateLinks(primary: releasePage),
    // Zapstore lists the 64-bit APK only.
    AndroidAbi.armeabiV7A => UpdateLinks(
      primary: UpdateLink(UpdateSource.apk, apkUrl(version, abi)),
      others: [releasePage],
    ),
    // An app Zapstore installed is updated by Zapstore: Android asks before
    // letting another source take it over.
    AndroidAbi.arm64V8A when installer == zapstorePackage => UpdateLinks(
      primary: zapstore,
      others: [releasePage],
    ),
    AndroidAbi.arm64V8A => UpdateLinks(
      primary: UpdateLink(UpdateSource.apk, apkUrl(version, abi)),
      others: [releasePage, zapstore],
    ),
  };
}
