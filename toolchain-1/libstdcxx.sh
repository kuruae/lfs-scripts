#!/bin/bash
source ./env.sh
source ./lib.sh

cd "$LFS/sources"
extract_and_cd "gcc-*.tar.*"

mkdir build && cd build

REAL_GCC_VERSION=$($LFS_TGT-gcc -dumpversion)

../libstdc++-v3/configure \
  --host="$LFS_TGT" \
  --build="$(../config.guess)" \
  --prefix=/usr \
  --disable-multilib \
  --disable-nls \
  --disable-libstdcxx-pch \
  --with-gxx-include-dir=/tools/$LFS_TGT/include/c++/$REAL_GCC_VERSION

make
make DESTDIR="$LFS" install

rm -v "$LFS/usr/lib/lib"{stdc++,stdc++fs,supc++}.la
cd "$LFS/sources"

echo "[LIBSTDC++ DONE]"
