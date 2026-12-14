# Changelog

Every WLWallet version lists the Wavelength SDK it's built on and the patches
it adds. Patches apply in order on top of `wavelength-sdk` at the pinned tag
(see `scripts/apply-patches.sh`). All versions so far are private betas.

## Unreleased

- Send: a payment paid from Wavelength credit (for example 993 sats + 7 fee,
  using a 1,000 sat top-up) was wrongly blocked as "over balance". The
  balance check now counts the credit route correctly.
- Patches: added #11 `send-fit-credit`.

## 0.0.4-beta (2026-11-27, build 5)

Wavelength SDK v0.2.1.

- Security: screenshots and screen recording are blocked while the recovery
  phrase is shown, and on the Backup, Unlock, Create and Restore screens.
- Security: Android 12+ device-to-device transfer is excluded, along with
  cloud backup. Release builds drop two unused permissions
  (`SYSTEM_ALERT_WINDOW`, `WRITE_EXTERNAL_STORAGE`) and turn off cleartext
  traffic.
- Passkey wallets are turned off until WLWallet has its own app ID and
  domain. Existing passkey wallets still unlock.
- New and restored wallets need a password of at least 8 characters.
  Confirming "I've written down my recovery phrase" now needs a 2-word check.
  Wrong-password attempts are slowed down. Wallet creation recovers safely
  if the app is killed partway through. Autofill and spellcheck are off for
  passwords and recovery words.
- Send: pasted `lightning:` and `bitcoin:` links unwrap like the Paste button.
  Amounts are never filled in automatically.
- Patches: added #10 `security-hardening`.
- Upgrade: install over 0.0.3-beta. All data is kept.

## 0.0.3-beta (2026-11-24, build 4)

Wavelength SDK v0.2.1.

- Send: a Paste button next to Scan QR.
- Receive: Share button, an expiry countdown (an expired invoice hides its
  QR), amount presets, and the last amount you used is remembered.
- Hide balances, and choose between sats and BTC display.
- Activity: search and filters (All, Sent, Received, Pending, Failed).
- Home: pull down to refresh.
- Patches: added #9 `qol-polish`.
- Upgrade: install over 0.0.2-beta.2. All data is kept.

## 0.0.2-beta.2 (2026-11-20, build 3)

Wavelength SDK v0.2.1.

- Send: Confirm is disabled when the quoted total is more than you can
  spend. The screen shows the shortfall and the largest invoice that would
  fit.
- Payment labels: tap an Activity row to name it. Labels stay on the phone.
- Patches: added #8 `send-fit-labels`.
- Upgrade: install over 0.0.2-beta.1. All data is kept.

## 0.0.2-beta.1 (2026-11-19, build 2)

Wavelength SDK v0.2.1.

- Write the recovery phrase down later. A new password wallet opens straight
  to Home with a "not backed up" reminder. Settings > Recovery phrase shows
  the words after you enter the wallet password.
- Android app backup turned off: your recovery phrase is the backup.
- Named "WLWallet, powered by Wavelength". Version shown in Settings > About.
- Patches: added #6 `phrase-later` and #7 `version-identity`.
- Upgrade: install over 0.0.1-beta. Wallets created before this version have
  no stored phrase, so keep the paper copy you wrote down.

## 0.0.1-beta (2026-11-18, build 1)

Wavelength SDK v0.2.1.

- Mainnet option, with a one-time risk acknowledgement. The test build
  preselects Signet and shows a TEST BUILD banner.
- Refresh health badge.
- Scan a QR code on Send, with a local invoice check.
- Patches: #1 `mainnet-option`, #2 `refresh-health`, #3 `send-scan-qr`,
  #4 `network-channels`, #5 `mainnet-ack-release-signing`.
