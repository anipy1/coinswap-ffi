# coinswap-dart

Dart bindings for the [Coinswap](https://github.com/citadel-tech/coinswap) protocol
**taker** API, backed by the shared [`ffi-commons`](../ffi-commons) Rust crate and
generated with [uniffi-dart](https://github.com/Uniffi-Dart/uniffi-dart).

> ⚠️ **Beta / experimental** — like the rest of coinswap-ffi, not recommended for
> mainnet use.

## Architecture

This package mirrors [bdk-dart](https://github.com/bitcoindevkit/bdk-dart):

- A thin Rust wrapper crate in [`native/`](native/) re-exports `coinswap-ffi`
  (`ffi-commons`) and pins matching `uniffi` / `uniffi-dart` versions.
- Dart bindings are generated into [`lib/coinswap.dart`](lib/coinswap.dart)
  (committed) by [`scripts/generate_bindings.sh`](scripts/generate_bindings.sh).
- The native library is compiled **from source on the consumer's machine** by
  [Dart Native Assets](https://dart.dev/interop/c-interop#native-assets) via
  [`hook/build.dart`](hook/build.dart) — no prebuilt binaries are shipped.

## Requirements

**To build (all consumers):**
- Dart SDK ≥ 3.10 (or a Flutter release bundling it)
- A Rust toolchain (`rustup`); the first build compiles the Coinswap stack and a
  vendored OpenSSL, which can take ~10 minutes (cached afterwards)

**At runtime (to actually swap):**
- Bitcoin Core with RPC, REST (`rest=1`), ZMQ (`zmqpubrawblock`/`zmqpubrawtx`,
  default `tcp://127.0.0.1:28332`) and `txindex=1`
- A Tor daemon (SOCKS 9050 + control port)

## Usage

```dart
import 'package:coinswap_dart/coinswap_dart.dart';

Future<void> main() async {
  // AsyncTaker runs the blocking FFI calls on a dedicated worker isolate.
  final taker = await AsyncTaker.init(
    dataDir: '/path/to/datadir',
    walletFileName: 'my_wallet',
    rpcConfig: createDefaultRpcConfig(),
    controlPort: 9051,
    torAuthPassword: '',
    zmqAddr: 'tcp://127.0.0.1:28332',
    password: null,
  );

  final balances = await taker.getBalances();
  print('spendable: ${balances.spendable}');

  await taker.dispose();
}
```

The raw blocking API (`Taker`, free functions) is also exported for CLI use and
tinkering — see [`example/main.dart`](example/main.dart).

## Development

```bash
just generate-bindings   # rebuild native lib + regenerate lib/coinswap.dart
just analyze
just test                # offline tests
just integration-test    # live swap tests, needs ../ffi-commons/ffi-docker-setup
```
