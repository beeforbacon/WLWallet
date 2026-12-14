# Building WLWallet

WLWallet is Lightning Labs' Wavelength SDK reference app
(`apps/rn-wallet-demo` in [wavelength-sdk](https://github.com/lightninglabs/wavelength-sdk))
with the patches in `patches/` applied on top. This repository doesn't
include the SDK itself; the steps below fetch it at a pinned tag.

## Requirements

- Linux or macOS, `git`, Node.js 22, `pnpm`
- JDK 17
- Android SDK with build-tools 36 and the NDK that React Native asks for
  (Android Studio's SDK Manager installs both)
- `ANDROID_HOME` pointing at the Android SDK, and `JAVA_HOME` at JDK 17

## 1. Get the source

```bash
scripts/apply-patches.sh
```

This clones `wavelength-sdk` into `vendor/wavelength-sdk`, checks out tag
`v0.2.1`, and applies the patches in order.

## 2. Add the wallet runtime

Download `Wavewalletdk.aar` from the
[wavelength v0.2.1 release](https://github.com/lightninglabs/wavelength/releases/tag/v0.2.1),
check it, and put it where the React Native package expects it:

```bash
sha256sum Wavewalletdk.aar
# 07d97821c268cfb432c67cc0b06ede1387ad45f8d404da835573fc89b2ef02fb
cp Wavewalletdk.aar vendor/wavelength-sdk/packages/react-native/android/libs/Wavewalletdk.aar
```

## 3. Install and build the JS packages

```bash
cd vendor/wavelength-sdk
pnpm install --frozen-lockfile
pnpm build
```

## 4. Run the tests

```bash
scripts/run-tests.sh
```

This runs the WLWallet unit tests and the app's TypeScript check. No wallet
and no network are involved.

## 5. Build an APK

There are two build channels:

- **Test build** (`EXPO_PUBLIC_WLWALLET_CHANNEL=test`): app id
  `engineering.lightning.wavelength.demo.test`, shows a "TEST BUILD"
  banner, and preselects Signet (test coins, no real value).
- **Release build** (variable unset): app id
  `engineering.lightning.wavelength.demo`, preselects mainnet.

```bash
cd vendor/wavelength-sdk/apps/rn-wallet-demo
export EXPO_PUBLIC_WLWALLET_CHANNEL=test NODE_ENV=production
npx expo prebuild --platform android --clean --no-install
cd android
./gradlew :app:assembleRelease -PreactNativeArchitectures=arm64-v8a
```

Use `-PreactNativeArchitectures=x86_64` for an x86_64 emulator. Use
`assembleRelease` rather than `assembleDebug`: debug builds don't embed the
JS bundle and need a running Metro server.

Release builds come out **unsigned**
(`app/build/outputs/apk/release/app-release-unsigned.apk`).

## 6. Sign

Create your own signing key once (`keytool` asks for the passwords):

```bash
scripts/release/make-release-key.sh
```

The key is stored in `~/.wlwallet-signing/`, outside the repository. Back it
up offline. If you lose it, you can't ship updates to apps already signed
with it.

Sign an APK:

```bash
scripts/release/sign-apk.sh path/to/app-release-unsigned.apk
```

This runs `zipalign` and `apksigner`, then prints the certificate and APK
SHA-256.

## Verify an APK

```bash
BT=$ANDROID_HOME/build-tools/36.0.0
$BT/aapt2 dump badging app.apk | grep -E '^package|application-label'
$BT/apksigner verify --print-certs app.apk
```

Official WLWallet APKs are signed with the certificate SHA-256
`1e4c439503940e53bb0dcafffb6dd539455ca24b96156d6e7f2a87def5853795`.
