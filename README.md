# WLWallet

WLWallet is a self-custodial Bitcoin and Lightning wallet for Android, built
on Lightning Labs' [Wavelength SDK](https://github.com/lightninglabs/wavelength-sdk).
It starts from the SDK's reference app and adds a set of patches on top:
mainnet support, safety checks, security hardening and everyday features.

> [!WARNING]
> **WLWallet is early beta software. Mainnet support works, but it isn't
> finished or audited.** Only use it with small amounts you can afford to
> lose. Keep your recovery phrase written down somewhere safe. If you lose
> the phone and the phrase, the funds are gone.
>
> Wavelength itself is new, and WLWallet depends on Lightning Labs' servers
> for most operations. See [Known limitations](#known-limitations) before you
> use it with real bitcoin.

## What it does

- Create or restore a wallet (12 or 24 words) on mainnet or Signet. Each
  wallet's network is fixed and always shown on screen; Signet wallets show
  a "TEST COINS" banner.
- Send and receive over Lightning, with a QR scanner and paste support.
  Before you can confirm a payment, WLWallet checks the invoice (checksum,
  network, expiry) and checks that the quoted total fits your spendable
  balance.
- Receive Lightning payments into an empty wallet.
- A refresh health badge that shows whether the wallet is keeping up with
  the network.
- Write the recovery phrase down later. It stays on the device, sealed with
  your wallet password, and the app keeps reminding you until you confirm
  the backup with a 2-word check.
- Payment labels, activity search and filters, hide balances, sats/BTC
  display, invoice expiry countdown, share invoice.
- Security hardening: screenshots and screen recording are blocked on
  sensitive screens, cloud backup and device-to-device transfer are
  excluded, cleartext traffic is off, passwords must be at least 8
  characters, and passwords and recovery words are never autofilled.

## Known limitations

- **No security audit yet.** There has been an internal code review, but no
  independent audit.
- **Deleting a wallet doesn't check its balance yet.** Move your funds out
  before deleting a wallet or clearing app data.
- **Some Lightning payers can't pay WLWallet invoices yet.** Strike and
  self-hosted LND work. Cash App currently fails. This is being tracked
  upstream in
  [lightninglabs/wavelength#1663](https://github.com/lightninglabs/wavelength/issues/1663).
- **Amounts under 1,000 sats** may not be sendable on their own. That's the
  current minimum for the Wavelength service on mainnet.
- **Mainnet chain data uses Lightning Labs' default Esplora host**, which
  is a staging server
  ([lightninglabs/wavelength#1462](https://github.com/lightninglabs/wavelength/issues/1462)).
- **Passkey wallets are turned off** until WLWallet has its own app ID and
  domain.
- The Android app ID is still the SDK reference app's
  (`engineering.lightning.wavelength.demo`).
- Android only. Not yet tested across a wide range of phones.

## Getting the app

There's no public APK release yet. To build it yourself, see
[docs/BUILDING.md](docs/BUILDING.md).

## How this repository works

The SDK isn't copied into this repository. `scripts/apply-patches.sh` fetches
`wavelength-sdk` at a pinned tag and applies the patches in `patches/` in
order. Each patch is one feature or fix, listed in
[CHANGELOG.md](CHANGELOG.md).

```
patches/            WLWallet's changes to the SDK reference app
scripts/            apply patches, run tests, sign release APKs
docs/BUILDING.md    full build instructions
docs/security-review.md
```

## Feedback

Bug reports and feature requests are welcome in
[Issues](https://github.com/beeforbacon/WLWallet/issues). WLWallet doesn't
accept outside code contributions or pull requests; see
[CONTRIBUTING.md](CONTRIBUTING.md). To report a security problem, see
[SECURITY.md](SECURITY.md).

## License

MIT, see [LICENSE](LICENSE) and [NOTICE](NOTICE). The Wavelength SDK is © Lightning Labs and
also MIT licensed. WLWallet is an independent project, not made or
endorsed by Lightning Labs.
