# Security review (Android)

Date: 2026-11-27
Scope: `wavelength-sdk` tag `v0.2.1` plus WLWallet patches #1–#9, with
patch #10 (`security-hardening`) as the fix for the findings below.

This was an internal code review. It is **not** an independent audit.

## Summary

The review found 3 High, 5 Medium, 3 Low and 2 architecture findings. Patch
#10 fixes most of them and adds no new dependencies. The ones still open are
listed below and in the README's known limitations.

## Findings

### High

- **H1: screenshot blocking didn't work on the recovery-phrase view.**
  **Fixed in #10.** On Android, React Native's `<Modal>` opens a separate
  dialog window that doesn't pick up `FLAG_SECURE` set afterwards on the
  activity. The phrase view now renders inside the main activity window.
  `FLAG_SECURE` was also added to the Backup, Unlock, Create and Restore
  screens.
- **H2: deleting or wiping a wallet doesn't check its balance or in-flight
  payments.** **Open.** It only checks whether the recovery-phrase backup
  is confirmed. Move your funds out before deleting a wallet.
- **H3: killing the app during wallet creation could lose the recovery
  phrase.** **Fixed in #10.** A "sealing" marker is written first. Storage
  is verified byte for byte, and partial writes are cleaned up. An
  interrupted creation either recovers or shows a persistent warning.

### Medium

- **M1: weak passwords, unchecked backup confirmation, no retry limit.**
  **Mostly fixed in #10.** New and restored wallets need at least 8
  characters. Backup confirmation needs a 2-word check. Wrong passwords get
  an increasing delay. Still open: optional biometric or device-PIN gating.
- **M2: Android 12+ device-to-device transfer wasn't excluded.** **Fixed in
  #10** with `dataExtractionRules` (excludes cloud backup and device
  transfer) and `fullBackupContent`.
- **M3: extra permissions and Google telemetry.** **Permissions fixed in
  #10** (`SYSTEM_ALERT_WINDOW` and `WRITE_EXTERNAL_STORAGE` removed from
  release builds). Still open: `expo-camera` pulls in Google ML Kit and
  Google's data transport library.
- **M4: input and memory hygiene.** **Fixed in #10:** autofill and
  spellcheck are off on sensitive fields, the password is cleared after
  unlock, and plaintext buffers are zeroed. Still open: auto-lock and
  clearing the clipboard after a timeout.
- **M5: supply chain and release hardening.** **Cleartext traffic turned
  off in #10.** Still open: `Wavewalletdk.aar` is checked only against the
  GitHub release digest (it isn't in Lightning Labs' signed manifest), R8
  minification is off, and the app ID is still the reference app's.

### Low

- **L1: the sealed-phrase parser accepted malformed input.** **Fixed in
  #10:** strict format checks, and a corrupt blob is reported as a format
  error rather than a wrong password.
- **L2: Send screen edge cases.** **Partly fixed in #10** (pasted URIs).
  Still open: local check of on-chain addresses, a minimum expiry for
  invoices, a guard against sub-minimum change
  ([lightninglabs/wavelength#1631](https://github.com/lightninglabs/wavelength/issues/1631)),
  and keeping in-flight sends across restarts.
- **L3: git pre-push checks.** OK.

### Architecture

- **A1: the mainnet Esplora URL is a staging host, and it's stored with each
  wallet.** **Open.** Moving to a stable endpoint will need a migration for
  existing wallets
  ([lightninglabs/wavelength#1462](https://github.com/lightninglabs/wavelength/issues/1462)).
- **A2: passkey enrollment was on, but couldn't work for WLWallet builds.**
  **Fixed in #10.** It's turned off until WLWallet has its own app ID and
  domain. Existing passkey unlock still works.
