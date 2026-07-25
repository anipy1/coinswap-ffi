#!/usr/bin/env bash
set -euo pipefail

# Get the directory where this script is located to set
# paths independently of the current working directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PKG_DIR="$SCRIPT_DIR/.."
NATIVE_DIR="$PKG_DIR/native"

OS=$(uname -s)
ARCH=$(uname -m)
echo "Running on $OS ($ARCH)"

cd "$PKG_DIR"

dart --version
dart pub get

if [[ "$OS" == "Darwin" ]]; then
    LIBNAME=libcoinswap_dart_ffi.dylib
elif [[ "$OS" == "Linux" ]]; then
    LIBNAME=libcoinswap_dart_ffi.so
else
    echo "Unsupported os: $OS" >&2
    exit 1
fi

# Build the native library so uniffi-bindgen can extract the proc-macro
# metadata from it (library mode).
cd "$NATIVE_DIR"
echo "Building coinswap_dart_ffi..."
cargo build --profile dev

# Generate Dart bindings using the local uniffi-bindgen wrapper
cargo run --profile dev --bin uniffi-bindgen -- generate --library --language dart --out-dir "$PKG_DIR/lib/" "$NATIVE_DIR/target/debug/$LIBNAME"

# Post-processing: uniffi-dart v0.1.1 camel-cases the definition of acronym-named
# records (RPCConfig -> RpcConfig) but emits the raw Rust name at reference sites
# (composite converters, function signatures). Rewrite the raw name so definitions
# and references agree. Idempotent: RpcConfig contains no RPCConfig substring.
GENERATED="$PKG_DIR/lib/coinswap.dart"
if [[ "$OS" == "Darwin" ]]; then
    sed -i '' 's/RPCConfig/RpcConfig/g' "$GENERATED"
else
    sed -i 's/RPCConfig/RpcConfig/g' "$GENERATED"
fi

echo "Bindings generated successfully!"
