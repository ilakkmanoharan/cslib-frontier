#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../lean"
export LEAN_PATH=.
lean -o ARE6Formal.olean ARE6Formal.lean
lean -o CIRACF04.olean CIRACF04.lean
lean CIRAC08D.lean
