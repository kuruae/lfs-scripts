#!/bin/bash
set -x

extract_and_cd() {
        local pattern="$1"

        local tarball
        tarball=$(find . -maxdepth 1 -type f -name "$pattern" | sort | head -n1)

        [[ -z "$tarball" ]] && {
                echo "No taball matching $pattern"
                exit 1
        }

        echo "Using $tarball"

        local before
        before=$(ls -ld */ 2>/dev/null || true)

        tar xf "$tarball"

        local after
        after=$(ls -1d */ 2>/dev/null || true)

        local dir
        dir=$(comm -13 <(echo "$before") <(echo "$after") | head -n1)
        # Fallback if comm fails
        if [[ -z "$dir" ]]; then
                dir=$(basename "$tarball")
                dir="${dir%.tar.*}"
        fi

        [[ ! -d "$dir" ]] && {
                echo "[ERR] Extracted directory not found"
                exit 1
        }
        cd "$dir"
}
