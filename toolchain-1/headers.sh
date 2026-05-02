#!/bin/bash
source ./env.sh
source ./lib.sh

cd "$LFS/sources"
extract_and_cd "linux-*.tar.*"

make mrproper
make headers

find usr/include -type f ! -name '*.h' -delete
mkdir -pv "$LFS/usr/include"
cp -rv usr/include/* "$LFS/usr/include"
cd "$LFS/sources"

echo "[HEADERS DONE]"
