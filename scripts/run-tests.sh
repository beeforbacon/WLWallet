#!/usr/bin/env bash
# Run every WLWallet unit test plus the app type check. No wallet, no network.
set -euo pipefail
APP="$(cd "$(dirname "$0")/.." && pwd)/vendor/wavelength-sdk/apps/rn-wallet-demo"
cd "$APP"
# Full tsx loader (ESM + CJS hooks). esm/index.mjs alone fails on
# extensionless imports inside .ts files loaded as CommonJS (2026-12-04).
TSX=../../packages/react/node_modules/tsx/dist/loader.mjs
fail=0
for t in src/wlwallet/*.test.mjs; do
  if out=$(node --import "$TSX" --test "$t" 2>&1); then
    echo "PASS $(basename "$t") ($(grep -oE '^ℹ tests [0-9]+' <<<"$out" | awk '{print $3}') tests)"
  else
    echo "FAIL $(basename "$t")"; echo "$out" | grep -E 'not ok|Error' | head -20; fail=1
  fi
done
if npx tsc --noEmit; then echo "PASS tsc"; else echo "FAIL tsc"; fail=1; fi
exit $fail
