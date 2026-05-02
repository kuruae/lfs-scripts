#!/bin/bash
set -euo pipefail

: "${LFS:?Need to set LFS}"
: "${LFS_TGT:?Need to set LFS_TGT}"

export PATH="$LFS/tools/bin:/usr/bin:/bin"
export MAKEFLAGS="-j$(nproc)"

[[ "$(whoami)" != "lfs" ]] && { echo "Run as lfs"; exit 1; }
[[ ! -d "$LFS/sources" ]] && { echo "Missing sources"; exit 1; }
[[ ! -d "$LFS/tools" ]] && { echo "Missing tools dir"; exit 1; }

echo "[ENV OK]"
