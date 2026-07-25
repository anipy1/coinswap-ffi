# Supported targets

The native library is compiled from source on the consumer's machine by Dart
Native Assets, so support is a function of the Rust targets configured in
[`native/rust-toolchain.toml`](native/rust-toolchain.toml) and of what has
actually been exercised.

| Target | Status |
| --- | --- |
| macOS arm64 | ✅ validated locally |
| Linux x86_64 | 🎯 configured, CI-validated once `test-dart.yml` lands |
| macOS x86_64 | 🎯 configured, untested |
| Linux arm64 | 🎯 configured, untested |
| Android arm64 / armv7 / x86_64 | 🎯 configured, untested (needs NDK; 16KB page alignment flags are in `native/.cargo/config.toml`) |
| iOS device / simulator | 🎯 configured, untested (needs Xcode toolchain) |
| Windows | ❌ not configured (Tor + vendored OpenSSL untested upstream) |
| Web | ❌ not possible (dart:ffi / native assets) |

Mobile targets cross-compile the whole Coinswap stack including vendored
OpenSSL (`openssl-sys` needs `perl` on the host). Validate a real device build
before claiming a target here.
