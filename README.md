# Dive Bar for macOS

Use your BUSY Bar to start and stop Skydive Voice and see your remaining ChatGPT allowance. This [third-party Homebrew tap](https://docs.brew.sh/Taps) installs the Mac companion. The [device app](https://github.com/ddrager/dive-bar/releases/latest) is a separate download.

## Install

You need macOS 14.2 or later, a compatible ChatGPT installation with Skydive enabled, [Homebrew](https://brew.sh) and current Xcode Command Line Tools. If the tools are missing, run `xcode-select --install` and finish the Apple installer first.

```sh
brew install --cask ddrager/tap/dive-bar
```

Quit any other copy of Dive Bar, then open the installed helper.

```sh
open "/Applications/Dive Bar.app"
```

Grant Accessibility to Dive Bar in System Settings → Privacy & Security. Connect the BUSY Bar using a USB data cable. Install version 1.1.1 on both sides. Look for the orange parachute icon. If the bar shows ALLOW MAC even with the switch on, choose **Dive → Fix Accessibility…** and follow the steps for replacing a stale entry. In the Dive menu, select Pair BUSY Bar only if the code matches your device. Repeat after reconnecting or restarting either app. Follow the [setup instructions](https://github.com/ddrager/dive-bar#connect-your-mac) to install the device package and complete setup.

## How this build works

Homebrew verifies the versioned source archive against the [cask’s SHA-256](Casks/dive-bar.rb). The cask runs the [Swift build script](https://github.com/ddrager/dive-bar/blob/1.1.1/mac/build.sh) as your user before installing the bundle. Your Mac builds and ad hoc signs the app with Hardened Runtime enabled. This release is not Apple-notarized. The cask leaves Gatekeeper and quarantine settings alone. After an update, macOS may ask you to grant Accessibility again.

## Update or remove

Quit Dive Bar from its menu before updating or removing it.

```sh
brew update
brew upgrade --cask ddrager/tap/dive-bar
```

To remove the companion, run `brew uninstall --cask dive-bar`. You can revoke Accessibility in System Settings. The app on the BUSY Bar stays installed.

[Source](https://github.com/ddrager/dive-bar) · [Privacy](https://github.com/ddrager/dive-bar/blob/main/PRIVACY.md) · [MIT license](LICENSE)
