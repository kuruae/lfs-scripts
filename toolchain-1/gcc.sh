#!/bin/bash
source ./env.sh
source ./lib.sh

cd "$LFS/sources"
extract_and_cd "gcc-*.tar.*"

tar xf ../mpfr-*.tar.xz && mv mpfr-* mpfr
tar xf ../gmp-*.tar.xz  && mv gmp-*  gmp
tar xf ../mpc-*.tar.gz  && mv mpc-*  mpc

# Fix lib64
sed -e '/m64=/s/lib64/lib/' -i.orig gcc/config/i386/t-linux64
mkdir build && cd build

../configure \
  --target="$LFS_TGT" \
  --prefix="$LFS/tools" \
  --with-sysroot="$LFS" \
  --without-headers \
  --disable-nls \
  --disable-shared \
  --disable-multilib \
  --disable-threads \
  --disable-libatomic \
  --disable-libgomp \
  --disable-libquadmath \
  --disable-libssp \
  --disable-libvtv \
  --enable-languages=c,c++

make
make install

# limits.h fix
cat ../gcc/limitx.h ../gcc/glimits.h ../gcc/limity.h > \
  "$("$LFS_TGT"-gcc -print-libgcc-file-name | sed 's/libgcc.a/include\/limits.h/')"

cd "$LFS/sources"
rm -rf gcc-*

echo "[GCC PASS1 DONE]"
