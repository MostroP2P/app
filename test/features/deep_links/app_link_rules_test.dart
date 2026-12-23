import 'package:flutter_test/flutter_test.dart';
import 'package:mostro/features/deep_links/models/app_link_rules.dart';

const _npub = 'npub1abcdefghijklmnopqrstuvwxyz0123456789acdefghjklmnpqrstuv';
const _hex = '82fa8cb978b43c79b2156585bac2c011176a21d2aead6d9f7c575c005be88390';
const _web = 'https://app.mostro.network';
const _book = BookAppLink();
const _node = NodeAppLink(_hex);

void main() {
  // The link, and what it asks for: a node, Book, or (null) nothing of ours.
  final cases = <String, AppLink?>{
    // The web address: the host is claimed whole, only the fragment routes.
    '$_web/#/node?mostro=$_hex': _node,
    '  HTTPS://APP.Mostro.Network:443#/node?mostro=$_hex\n': _node,
    '$_web/any/path?x=1#/node?mostro=$_hex': _node,
    '$_web/%2e%2e/#/node?mostro=$_hex': _node,
    '$_web/#/node?x=1&mostro=$_npub&y=2': const NodeAppLink(_npub),
    '$_web/#/node?mostro=%zz': const NodeAppLink('%zz'), // the core refuses it
    // Anything but the node fragment opens Book, never its own route.
    for (final f in [
      '',
      '/',
      '/order_book',
      '/trade_detail/e215c07e',
      '/pay_invoice/e215c07e',
      '/order_link?link=mostro:e215c07e',
      '/settings',
      '/choose-node',
      '/walkthrough?mostro=$_hex',
      '/nodes?mostro=$_hex',
      '/node/?mostro=$_hex',
      '/NODE?mostro=$_hex',
      '//node?mostro=$_hex',
      '//evil.example/node?mostro=$_hex',
      'https://evil.example/node?mostro=$_hex',
      'node?mostro=$_hex',
      'mostro:node?mostro=$_hex',
      // A node fragment with no single usable key.
      '/node',
      '/node?',
      '/node?mostro',
      '/node?mostro=',
      '/node?mostro=%20',
      '/node?other=$_hex',
      '/node?mostro=$_hex&mostro=$_npub',
      '/node?mostro=$_hex&mostro=$_hex',
    ])
      '$_web/#$f': _book,
    // Not the app's host or scheme.
    for (final u in [
      'http://app.mostro.network/#/node?mostro=$_hex',
      'ftp://app.mostro.network/#/node?mostro=$_hex',
      'app.mostro.network/#/node?mostro=$_hex',
      '//app.mostro.network/#/node?mostro=$_hex',
      'https://mostro.network/app/#/node?mostro=$_hex',
      'https://www.mostro.network/#/node?mostro=$_hex',
      'https://other.app.mostro.network/#/node?mostro=$_hex',
      'https://app.mostro.network.evil.example/#/node?mostro=$_hex',
      'https://evil-app.mostro.network/#/node?mostro=$_hex',
      'https://app-mostro.network/#/node?mostro=$_hex',
      'https://app.mostro.network./#/node?mostro=$_hex',
      'https://app.mostro.network@evil.example/#/node?mostro=$_hex',
      'https://user@app.mostro.network/#/node?mostro=$_hex',
      'https://app.mostro.network:8443/#/node?mostro=$_hex',
      'https://evil.example/?u=$_web/#/node?mostro=$_hex',
      'https:///#/node?mostro=$_hex',
      'https://',
      '',
      'not a link',
      'nostr:npub1abc',
    ])
      u: null,
    // mostro:node, the native form; order links stay with the order screen.
    'mostro:node?mostro=$_hex': _node,
    'mostro://node/?mostro=$_hex': _node,
    '  MOSTRO:node?mostro=$_hex ': _node,
    'mostro:node': _book,
    'mostro:node?mostro=': _book,
    'mostro:node?mostro=$_hex&mostro=$_npub': _book,
    'mostro://node': _book,
    'mostro:e215c07e-b1f9-45b0-9640-0295067ee99a?relays=wss://nos.lol': null,
    'mostro://e215c07e-b1f9-45b0-9640-0295067ee99a': null,
    'mostro:nodes?mostro=$_hex': null,
    'mostro:node/x?mostro=$_hex': null,
    'mostro://node.evil.example?mostro=$_hex': null,
    'mostro://x@node?mostro=$_hex': null,
    'mostro://node:80?mostro=$_hex': null,
  };

  cases.forEach((link, expected) {
    test('${expected ?? 'not ours'}: $link', () {
      expect(parseAppLink(link), expected == null ? isNull : equals(expected));
    });
  });
}
