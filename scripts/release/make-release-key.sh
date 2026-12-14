#!/usr/bin/env bash
# WLWallet: create your Android release signing key. RUN IT YOURSELF in
# your own terminal; keytool prompts for the passwords. Never paste them into a
# chat, file, or agent session.
#
# The key lives OUTSIDE the repo, mode 600. Back it up offline (e.g. two USB
# drives). If it is lost, already-installed WLWallet apps can never be updated
# with a new APK; users would have to move funds out and reinstall.
set -euo pipefail
DIR="${WLWALLET_KEY_DIR:-$HOME/.wlwallet-signing}"
KS="$DIR/wlwallet-release.jks"
ALIAS="${WLWALLET_KEY_ALIAS:-wlwallet}"
KEYTOOL="${KEYTOOL:-${JAVA_HOME:+$JAVA_HOME/bin/}keytool}"
if [[ -e "$KS" ]]; then echo "Refusing: $KS already exists." >&2; exit 1; fi
umask 077; mkdir -p "$DIR"; chmod 700 "$DIR"
"$KEYTOOL" -genkeypair -v -keystore "$KS" -storetype PKCS12 -alias "$ALIAS" \
  -keyalg RSA -keysize 4096 -validity 10000 \
  -dname "CN=WLWallet, O=WLWallet, C=US"
chmod 600 "$KS"
echo
echo "Created $KS (alias $ALIAS)."
echo "Now back it up offline. The certificate fingerprint is printed when you sign an APK."
