#!/usr/bin/env bash
# WLWallet: sign an UNSIGNED release APK with your release key.
# RUN IT YOURSELF; apksigner prompts for the keystore password.
# Usage: scripts/release/sign-apk.sh <unsigned.apk> [out.apk]
set -euo pipefail
IN="$1"; OUT="${2:-${IN%-unsigned.apk}-signed.apk}"
KS="${WLWALLET_KEYSTORE:-$HOME/.wlwallet-signing/wlwallet-release.jks}"
ALIAS="${WLWALLET_KEY_ALIAS:-wlwallet}"
BT="${BUILD_TOOLS:-${ANDROID_HOME:?set ANDROID_HOME or BUILD_TOOLS}/build-tools/36.0.0}"
[[ -f "$KS" ]] || { echo "No keystore at $KS. Run make-release-key.sh first." >&2; exit 1; }
"$BT/zipalign" -P 16 -f 4 "$IN" "$OUT.aligned"
"$BT/apksigner" sign --ks "$KS" --ks-key-alias "$ALIAS" --out "$OUT" "$OUT.aligned"
rm -f "$OUT.aligned"
"$BT/apksigner" verify --print-certs "$OUT" | grep -E "Signer #1 certificate (DN|SHA-256)"
sha256sum "$OUT"
