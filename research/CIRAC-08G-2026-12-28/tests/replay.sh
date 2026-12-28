#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build${LEAN_PATH:+:$LEAN_PATH}"
lean --version | tee evidence/toolchain.txt
for f in ARE6Formal CIRACF04 CIRAC08D CIRAC08E MarkerTail CIRAC08F CIRAC08G; do
  lean -o "$build/$f.olean" "lean/$f.lean" | tee "evidence/$f.log"
done
