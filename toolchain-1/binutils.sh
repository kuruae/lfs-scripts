#!/bin/bash
source ./env.sh
source ./lib.sh

cd "$LFS/sources"
extract_and_cd "binutils-*.tar.*"
mkdir build && cd build

../configure \
  --prefix="$LFS/tools" \
  --with-sysroot="$LFS" \
  --target="$LFS_TGT" \
  --disable-nls \
  --enable-gprofng=no \
  --disable-werror

make
make install

cd "$LFS/sources"

echo "[BINUTILS PASS1 DONE]"
