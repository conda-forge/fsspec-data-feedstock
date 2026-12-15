#!/usr/bin/env bash
set -eu

cd rust
cargo-bundle-licenses --format yaml --output ../THIRDPARTY.yml
case "$target_platform" in
    osx-*) lib=libfsspec_data.dylib; identity="-Wl,-install_name,@rpath/$lib"; lib_rpath='@loader_path' ;;
    linux-*) lib=libfsspec_data.so; identity="-Wl,-soname,$lib"; lib_rpath='$ORIGIN' ;;
esac
cargo rustc --locked --release -p fsspec_data_capi --features shared-fs --target-dir target --lib -- \
    -L "native=$PREFIX/lib" -l dylib=fsspec -C "link-arg=$identity" -C "link-arg=-Wl,-rpath,$lib_rpath"
install -d "$PREFIX/lib" "$PREFIX/include"
install -m 755 "target/$CARGO_BUILD_TARGET/release/$lib" "$PREFIX/lib/$lib"
install -m 644 include/fsspec_data.h "$PREFIX/include/fsspec_data.h"
