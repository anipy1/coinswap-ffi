// Standalone Coinswap taker walkthrough — no Flutter required.
//
// Run it with:   dart run example/main.dart [--swap]
//
// Prerequisites
// -------------
// 1. A Rust toolchain (rustup). The first run compiles the Coinswap stack via
//    Dart Native Assets and can take ~10 minutes; later runs are cached.
// 2. A running backend. The easiest is the repo's Docker dev stack
//    (bitcoind regtest + Tor + 4 makers):
//
//        cd ../ffi-commons && ./ffi-docker-setup start 4
//
//    Its defaults are baked in below; point the env vars at your own
//    signet/Mutinynet infrastructure to run against a public network:
//
//        COINSWAP_RPC_URL, COINSWAP_RPC_USER, COINSWAP_RPC_PASSWORD,
//        COINSWAP_TOR_CONTROL_PORT, COINSWAP_TOR_PASSWORD, COINSWAP_ZMQ_ADDR
//
// Without --swap the walkthrough is read-only-ish (init, sync, offers,
// balances, fresh address). With --swap it executes a real 2-maker Legacy
// coinswap of 500k sats, which takes several minutes.
import 'dart:io';

import 'package:coinswap_dart/coinswap_dart.dart';

String env(String key, String fallback) =>
    Platform.environment[key] ?? fallback;

Future<void> main(List<String> args) async {
  final doSwap = args.contains('--swap');

  // Step 0: a zero-infrastructure FFI smoke test. This record is built in
  // Rust and crosses the FFI boundary — if this prints, the bindings work.
  final defaults = createDefaultRpcConfig();
  print('FFI smoke test — default RpcConfig from Rust: ${defaults.url}');

  final walletName = env('COINSWAP_WALLET', 'dart_example_wallet');
  final dataDir = env(
    'COINSWAP_DATA_DIR',
    '${Platform.environment['HOME']}/.coinswap/taker',
  );
  final rpcConfig = RpcConfig(
    url: env('COINSWAP_RPC_URL', 'localhost:18442'),
    username: env('COINSWAP_RPC_USER', 'user'),
    password: env('COINSWAP_RPC_PASSWORD', 'password'),
    walletName: walletName,
  );

  // Step 1: bring up the Taker on its worker isolate. Taker.init is a
  // blocking call (wallet load + Bitcoin Core handshake), which is exactly
  // why AsyncTaker exists — the event loop below stays responsive.
  print('\nInitializing Taker (wallet: $walletName)...');
  final AsyncTaker taker;
  try {
    taker = await AsyncTaker.init(
      dataDir: dataDir,
      walletFileName: walletName,
      rpcConfig: rpcConfig,
      controlPort: int.parse(env('COINSWAP_TOR_CONTROL_PORT', '9051')),
      torAuthPassword: env('COINSWAP_TOR_PASSWORD', 'coinswap'),
      zmqAddr: env('COINSWAP_ZMQ_ADDR', 'tcp://127.0.0.1:28332'),
      password: '',
    );
  } on TakerException catch (e) {
    print('✗ Could not initialize the Taker: $e');
    print('  Is your backend running? Start the dev stack with:');
    print('    cd ../ffi-commons && ./ffi-docker-setup start 4');
    exitCode = 1;
    return;
  }
  print('✓ Taker initialized');

  try {
    await taker.setupLogging(dataDir: dataDir, logLevel: 'Info');

    // Step 2: discover makers. This reaches out over Tor and can take a
    // couple of minutes on first run while the offerbook fills.
    print('\nSyncing offerbook (Tor round trips — be patient)...');
    await withSpinner(() => taker.syncOfferbookAndWait());
    final offerBook = await taker.fetchOffers();
    print('✓ Offerbook synced — ${offerBook.makers.length} maker(s) found');
    for (final (i, maker) in offerBook.makers.indexed) {
      final offer = maker.offer;
      print(
        '  Maker ${i + 1}: ${maker.address.address}'
        ' [${maker.state.stateType}]',
      );
      if (offer != null) {
        print(
          '    base fee: ${offer.baseFee} sats,'
          ' rel fee: ${offer.amountRelativeFeePct}%,'
          ' size: ${offer.minSize}–${offer.maxSize} sats',
        );
      }
    }

    // Step 3: wallet state.
    print('\nSyncing wallet...');
    await withSpinner(() => taker.syncAndSave());
    var balances = await taker.getBalances();
    printBalances('Balances', balances);

    // Step 4: get a fresh address, and wait for the user to fund it if the
    // wallet is empty.
    final address = await taker.getNextExternalAddress(
      addressType: AddressType(addrType: 'P2WPKH'),
    );
    print('\nDeposit address: ${address.address}');
    if (balances.spendable == 0) {
      print(
        'Wallet is empty. Fund the address above'
        ' (regtest: docker exec coinswap-bitcoind bitcoin-cli -regtest'
        ' -rpcport=18442 -rpcuser=user -rpcpassword=password'
        ' -rpcwallet=test sendtoaddress ${address.address} 1.0),'
        ' then press Enter...',
      );
      stdin.readLineSync();
      await withSpinner(() => taker.syncAndSave());
      balances = await taker.getBalances();
      printBalances('Updated balances', balances);
    }

    // Step 5 (optional): the actual coinswap.
    if (doSwap) {
      final params = SwapParams(
        protocol: 'Legacy',
        sendAmount: 500000,
        makerCount: 2,
        txCount: 1,
        requiredConfirms: 1,
        manuallySelectedOutpoints: null,
        preferredMakers: null,
      );
      print(
        '\nPreparing coinswap: ${params.sendAmount} sats'
        ' through ${params.makerCount} makers (${params.protocol})...',
      );
      final swapId = await withSpinner(
        () => taker.prepareCoinswap(swapParams: params),
      );
      print('✓ Swap prepared (id: $swapId)');

      print(
        'Executing coinswap — this takes several minutes.'
        ' The spinner proves your event loop is not blocked:',
      );
      final report = await withSpinner(
        () => taker.startCoinswap(swapId: swapId),
      );

      print('\n✅ Coinswap completed!');
      print('  swap id:       ${report.swapId}');
      print('  status:        ${report.status}');
      print(
        '  duration:      ${report.swapDurationSeconds.toStringAsFixed(1)} s',
      );
      print('  outgoing:      ${report.outgoingAmount} sats');
      print('  incoming:      ${report.incomingAmount} sats');
      print('  maker fees:    ${report.totalMakerFees} sats');
      print('  mining fee:    ${report.miningFee} sats');
      print('  fee overall:   ${report.feePercentage.toStringAsFixed(4)} %');
      print('  makers used:   ${report.makerAddresses.join(', ')}');

      await withSpinner(() => taker.syncAndSave());
      printBalances('Final balances', await taker.getBalances());
    } else {
      print('\n(Re-run with --swap to execute a real 2-maker coinswap.)');
    }
  } on TakerException catch (e) {
    print('\n✗ Taker error: $e');
    exitCode = 1;
  } finally {
    await taker.dispose(force: true);
  }
}

void printBalances(String label, Balances balances) {
  print('$label:');
  print('  spendable: ${balances.spendable} sats');
  print('  regular:   ${balances.regular} sats');
  print('  swap:      ${balances.swap} sats');
  print('  contract:  ${balances.contract} sats');
  print('  fidelity:  ${balances.fidelity} sats');
}

/// Runs [operation] while ticking a spinner on stderr — visible proof that
/// the blocking FFI call is running on the worker isolate, not this one.
Future<T> withSpinner<T>(Future<T> Function() operation) async {
  const frames = ['⠋', '⠙', '⠹', '⠸', '⠼', '⠴', '⠦', '⠧', '⠇', '⠏'];
  var i = 0;
  final timer = Stopwatch()..start();
  final ticker = Stream<void>.periodic(const Duration(milliseconds: 120));
  final subscription = ticker.listen((_) {
    stderr.write(
      '\r${frames[i++ % frames.length]}'
      ' ${timer.elapsed.inSeconds}s ',
    );
  });
  try {
    return await operation();
  } finally {
    await subscription.cancel();
    stderr.write('\r  \r');
  }
}
