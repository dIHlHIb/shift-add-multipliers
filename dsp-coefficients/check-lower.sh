#!/bin/sh
# Lean 4.19.0, no external packages. Use a separate cache for these checks.
set -eu
cd "$(dirname "$0")/proof"
mkdir -p .lower-build
export LEAN_PATH=.lower-build
for mod in McmAudit R06Graph ModularTransfer Q15Upper Lower Early
do
  lean -j1 -s32768 -o ".lower-build/$mod.olean" "$mod.lean"
done
for mod in FFTLower SingleLower FourLower FilterLower LongLower
do
  lean -j1 -s32768 "$mod.lean"
done
