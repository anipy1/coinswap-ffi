// Offline tests: exercise the FFI boundary without any Bitcoin Core, Tor, or
// maker infrastructure. They still require a Rust toolchain — `dart test`
// compiles the native library through the Native Assets hook on first run.
import 'dart:io';

import 'package:coinswap_dart/coinswap_dart.dart';
import 'package:test/test.dart';

void main() {
  test('createDefaultRpcConfig returns the Rust-side defaults', () {
    final config = createDefaultRpcConfig();
    expect(config.url, 'http://127.0.0.1:38332');
    expect(config.username, 'user');
    expect(config.password, 'password');
    expect(config.walletName, 'coinswap_wallet');
  });

  test('records round-trip their fields', () {
    final params = SwapParams(
      protocol: 'Legacy',
      sendAmount: 500000,
      makerCount: 2,
      txCount: 1,
      requiredConfirms: 1,
      manuallySelectedOutpoints: null,
      preferredMakers: ['maker.onion:6102'],
    );
    expect(params.sendAmount, 500000);
    expect(params.makerCount, 2);
    expect(params.protocol, 'Legacy');
    expect(params.preferredMakers, ['maker.onion:6102']);

    final addressType = AddressType(addrType: 'P2WPKH');
    expect(addressType.addrType, 'P2WPKH');
  });

  test('isWalletEncrypted on a missing wallet reports unencrypted', () {
    // The Rust side treats an unreadable/missing store as not encrypted
    // rather than erroring.
    expect(
      isWalletEncrypted(walletPath: '/nonexistent/path/to/wallet'),
      isFalse,
    );
  });

  test(
    'Taker.init against a closed RPC port throws instead of crashing',
    () {
      final tempDir = Directory.systemTemp.createTempSync('coinswap_test_');
      addTearDown(() => tempDir.deleteSync(recursive: true));
      expect(
        () => Taker.init(
          dataDir: tempDir.path,
          walletFileName: 'offline_test_wallet',
          rpcConfig: RpcConfig(
            // Reserved port that nothing listens on.
            url: 'localhost:1',
            username: 'user',
            password: 'password',
            walletName: 'offline_test_wallet',
          ),
          controlPort: 9051,
          torAuthPassword: '',
          zmqAddr: 'tcp://127.0.0.1:28332',
          password: '',
        ),
        throwsA(isA<TakerException>()),
      );
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );
}
