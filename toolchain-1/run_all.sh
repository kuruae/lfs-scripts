#!/bin/bash
set -e

./binutils.sh
./gcc.sh
./headers.sh
./glibc.sh
./cpp.sh

echo "TOOLCHAIN PASS1 COMPLETE"
