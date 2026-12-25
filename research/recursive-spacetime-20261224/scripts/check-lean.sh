#!/usr/bin/env bash
set -euo pipefail
lean --version
if grep -R -nE '^\s*(axiom|sorry|admit)\b|\b(sorry|admit)\b' LeanProofs --include='*.lean' 2>/dev/null; then
  echo "Unacceptable proof placeholder/axiom found"; exit 1
fi
shopt -s nullglob
files=(LeanProofs/*.lean)
if [ "${#files[@]}" -eq 0 ]; then echo "No Lean files in this branch"; exit 0; fi
for f in "${files[@]}"; do echo "Checking $f"; lean "$f"; done
