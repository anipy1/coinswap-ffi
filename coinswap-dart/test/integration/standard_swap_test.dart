// Live 2-maker Legacy swap against the ffi-docker-setup dev stack.
//
// Gated: runs only with COINSWAP_INTEGRATION_TEST=1. Start the stack first:
//   cd ../ffi-commons && ./ffi-docker-setup start 4
@Tags(['integration'])
library;

import 'dart:io';

import 'package:coinswap_dart/coinswap_dart.dart';
import 'package:test/test.dart';

const walletName = 'dart_legacy_wallet';

bool get integrationEnabled =>
    Platform.environment['COINSWAP_INTEGRATION_TEST'] == '1';

void cleanupTestWallets() {
  final home = Platform.environment['HOME']!;
  final walletsDir = Directory('$home/.coinswap/taker/wallets');
  if (walletsDir.existsSync()) {
    for (final entry in walletsDir.listSync()) {
      final name = entry.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
      if (name.startsWith(walletName)) {
        entry.deleteSync(recursive: true);
      }
    }
  }
  Process.runSync('docker', [
    'exec',
    'coinswap-bitcoind',
    'bitcoin-cli',
    '-regtest',
    '-rpcport=18442',
    '-rpcuser=user',
    '-rpcpassword=password',
    'unloadwallet',
    walletName,
  ]);
}

void fundAddress(String address) {
  final result = Process.runSync('docker', [
    'exec',
    'coinswap-bitcoind',
    'bitcoin-cli',
    '-regtest',
    '-rpcport=18442',
    '-rpcuser=user',
    '-rpcpassword=password',
    '-rpcwallet=test',
    'sendtoaddress',
    address,
    '1.0',
  ]);
  expect(
    result.exitCode,
    0,
    reason: 'funding sendtoaddress failed: ${result.stderr}',
  );
}

void main() {
  test(
    'standard 2-maker Legacy swap completes with a sane SwapReport',
    () async {
      cleanupTestWallets();

      final home = Platform.environment['HOME']!;
      final dataDir = '$home/.coinswap/taker';
      final taker = await AsyncTaker.init(
        dataDir: dataDir,
        walletFileName: walletName,
        rpcConfig: RpcConfig(
          url: 'localhost:18442',
          username: 'user',
          password: 'password',
          walletName: walletName,
        ),
        controlPort: 9051,
        torAuthPassword: 'coinswap',
        zmqAddr: 'tcp://127.0.0.1:28332',
        password: '',
      );
      addTearDown(() => taker.dispose(force: true));

      await taker.setupLogging(dataDir: dataDir, logLevel: 'Info');

      await taker.syncOfferbookAndWait();
      final offerBook = await taker.fetchOffers();
      expect(
        offerBook.makers.length,
        greaterThanOrEqualTo(2),
        reason: 'the docker stack should expose at least 2 makers',
      );

      await taker.syncAndSave();
      final address = await taker.getNextExternalAddress(
        addressType: AddressType(addrType: 'P2WPKH'),
      );
      fundAddress(address.address);
      await Future<void>.delayed(const Duration(seconds: 2));
      await taker.syncAndSave();

      final balances = await taker.getBalances();
      expect(balances.spendable, greaterThan(0));

      final swapId = await taker.prepareCoinswap(
        swapParams: SwapParams(
          protocol: 'Legacy',
          sendAmount: 500000,
          makerCount: 2,
          txCount: 1,
          requiredConfirms: 1,
          manuallySelectedOutpoints: null,
          preferredMakers: null,
        ),
      );
      expect(swapId, isNotEmpty);

      final report = await taker.startCoinswap(swapId: swapId);
      expect(report.swapId, swapId);
      expect(report.makerAddresses, hasLength(2));
      expect(report.totalMakerFees, greaterThan(0));
      expect(report.outgoingAmount, greaterThan(0));

      await taker.syncAndSave();
      final finalBalances = await taker.getBalances();
      expect(finalBalances.spendable, greaterThan(0));

      // Disposed-guard contract (see async_taker_test.dart).
      await taker.dispose(force: true);
      expect(() => taker.getBalances(), throwsStateError);
    },
    skip: integrationEnabled
        ? false
        : 'set COINSWAP_INTEGRATION_TEST=1 and start ffi-docker-setup',
  );
}
