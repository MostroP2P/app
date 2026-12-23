import 'package:flutter/services.dart';
import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart'
    show AnyhowException, PlatformInt64, PlatformInt64Util;
import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/core/services/identity_service.dart';
import 'package:mostro/src/rust/api/identity.dart';
import 'package:mostro/src/rust/api/types.dart';
import 'package:mostro/src/rust/frb_generated.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _mnemonicKey = 'mostro_identity_mnemonic';
const _old =
    'abandon abandon abandon abandon abandon abandon '
    'abandon abandon abandon abandon abandon about';
const _new =
    'prefer olympic float negative alarm mechanic '
    'capital because sausage struggle travel trade';

/// Secure storage as the plugin serves it over its channel, with the two
/// failures seen on Android (#981): reads that come back empty with no error,
/// and writes that throw.
class _Storage {
  Map<String, String> entries = {};
  bool readsEmpty = false;
  bool readsThrow = false;
  bool writesThrow = false;

  /// Every write but the first [writesAllowed] throws, when set.
  int? writesAllowed;
  final List<String> written = [];

  Future<Object?> handle(MethodCall call) async {
    final args = (call.arguments as Map).cast<String, Object?>();
    final key = args['key'] as String?;
    switch (call.method) {
      case 'readAll':
        if (readsThrow) throw PlatformException(code: 'read');
        return readsEmpty ? <String, String>{} : {...entries};
      case 'read':
        if (readsThrow) throw PlatformException(code: 'read');
        return readsEmpty ? null : entries[key];
      case 'write':
        if (writesThrow || writesAllowed == 0) {
          throw PlatformException(code: 'write');
        }
        if (writesAllowed case final left?) writesAllowed = left - 1;
        written.add(key!);
        entries[key] = args['value']! as String;
        return null;
      case 'delete':
        entries.remove(key);
        return null;
    }
    return null;
  }
}

/// The identity slot as Rust keeps it, and what was asked of it.
class _Api implements RustLibApi {
  bool loaded = false;
  int creates = 0;
  int deletes = 0;

  @override
  Future<IdentityCreationResult> crateApiIdentityCreateIdentity() async {
    if (loaded) throw AnyhowException('AlreadyExists');
    creates++;
    loaded = true;
    return IdentityCreationResult(
      publicKey: 'created',
      mnemonicWords: _new.split(' '),
    );
  }

  @override
  Future<void> crateApiIdentityDeleteIdentity() async {
    if (!loaded) throw AnyhowException('NoIdentity');
    deletes++;
    loaded = false;
  }

  @override
  Future<void> crateApiIdentityValidateMnemonic({
    required List<String> words,
  }) async {}

  IdentityInfo _load() {
    loaded = true;
    return IdentityInfo(
      publicKey: 'loaded',
      privacyMode: false,
      tradeKeyIndex: 0,
      createdAt: PlatformInt64Util.from(0),
    );
  }

  @override
  Future<IdentityInfo> crateApiIdentityImportFromMnemonic({
    required List<String> words,
    required bool recover,
  }) async => _load();

  @override
  Future<IdentityInfo> crateApiIdentityLoadIdentityFromMnemonic({
    required List<String> words,
    required int tradeKeyIndex,
    required bool privacyMode,
    PlatformInt64? createdAt,
  }) async => _load();

  @override
  Future<void> crateApiReputationSetPrivacyMode({
    required bool enabled,
  }) async {}

  @override
  Future<void> crateApiIdentityRestoreIdentitySession() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Startup's own handling: the failure is reported and startup goes on.
Future<void> _launch() async {
  try {
    await IdentityService.initialize();
  } catch (_) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final api = _Api();
  late _Storage storage;

  setUpAll(() => RustLib.initMock(api: api));
  setUp(() {
    api
      ..loaded = false
      ..creates = 0
      ..deletes = 0;
    storage = _Storage();
    SharedPreferences.setMockInitialValues({});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          storage.handle,
        );
  });

  test('words that read back empty after a healthy launch are not a first '
      'launch', () async {
    await _launch();
    expect(storage.entries[_mnemonicKey], _new);
    // The next launch, with the encrypted storage unreadable.
    api
      ..loaded = false
      ..creates = 0;
    storage
      ..readsEmpty = true
      ..written.clear();

    await _launch();

    expect(api.creates, 0, reason: 'the stored identity may still come back');
    expect(api.loaded, isFalse);
    expect(storage.written, isEmpty, reason: 'a write would replace the words');
  });

  test('a first launch that cannot store its words leaves no identity to '
      'trade with', () async {
    storage.writesThrow = true;

    await _launch();

    expect(api.loaded, isFalse);
  });

  test('words that do not read back are not stored words', () async {
    storage.readsEmpty = true;

    await _launch();

    expect(api.loaded, isFalse);
  });

  for (final (name, swap) in <(String, Future<void> Function())>[
    ('generation', () => IdentityService.regenerate()),
    ('import', () => IdentityService.importAndStore(_new.split(' '))),
  ]) {
    test('a $name deletes nothing while words cannot be stored', () async {
      storage
        ..entries = {_mnemonicKey: _old}
        ..writesThrow = true;
      api.loaded = true;

      await expectLater(swap(), throwsA(anything));

      expect(api.deletes, 0, reason: 'the deletion wipes trades and chats');
      expect(api.loaded, isTrue);
      expect(storage.entries[_mnemonicKey], _old);
    });
  }

  test('words that cannot be read are not reported as absent', () async {
    storage.readsThrow = true;

    await expectLater(IdentityService.getMnemonicWords(), throwsA(anything));
  });
}
