#!/bin/bash
source ./env.sh
source ./lib.sh

cd "$LFS/sources"
extract_and_cd "glibc-*.tar.*"
mkdir -pv "$LFS/lib64"
ln -sfv ../lib/ld-linux-x86-64.so.2 $LFS/lib64/ld-linux-x86-64.so.2
mkdir build && cd build

echo "rootsbindir=/usr/sbin" > configparms

../configure \
  CC="$LFS_TGT-gcc" \
  CXX=false \
  --prefix=/usr \
  --host="$LFS_TGT" \
  --build="$(../scripts/config.guess)" \
  --enable-kernel=4.14 \
  --with-headers="$LFS/usr/include" \
  libc_cv_slibdir=/usr/lib

make
make DESTDIR="$LFS" install

echo 'int main(){}' | "$LFS_TGT"-gcc -xc -
readelf -l a.out | grep ld-linux || echo "WARNING: linker issue"
rm -f a.out

echo "[GLIBC DONE]"
