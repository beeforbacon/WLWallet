#!/usr/bin/env bash
# Fetch the Wavelength SDK at the pinned tag and apply WLWallet's patches in order.
# Usage: scripts/apply-patches.sh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SDK_TAG="v0.2.1"
SDK="$ROOT/vendor/wavelength-sdk"
PATCHES=(
  mainnet-option
  refresh-health
  send-scan-qr
  network-channels
  mainnet-ack-release-signing
  phrase-later
  version-identity
  send-fit-labels
  qol-polish
  security-hardening
  send-fit-credit
)

if [[ ! -d "$SDK/.git" ]]; then
  git clone https://github.com/lightninglabs/wavelength-sdk.git "$SDK"
fi
cd "$SDK"
if [[ -n "$(git status --porcelain)" ]]; then
  echo "vendor/wavelength-sdk has local changes; refusing to overwrite them." >&2
  exit 1
fi
git fetch --tags origin
git checkout -q "$SDK_TAG"
for p in "${PATCHES[@]}"; do
  echo "applying $p"
  git apply "$ROOT/patches/rn-wallet-demo-$p.patch"
done
echo "Done: wavelength-sdk $SDK_TAG + ${#PATCHES[@]} WLWallet patches."
