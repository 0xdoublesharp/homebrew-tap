# Gnarlyr Homebrew Tap

Install [Gnarlyr Companion](https://gnarlyr.com/companion.html) for the full-size SNOWSKY ECHO on Apple Silicon Macs running macOS Ventura or later.

## Install

```sh
brew install --cask 0xdoublesharp/tap/gnarlyr-companion
```

Beta builds are ad hoc signed. If macOS blocks the app, open **System Settings → Privacy & Security** and choose **Open Anyway** if offered. You can also clear quarantine for the app at its default installation location.

```sh
sudo xattr -dr com.apple.quarantine "/Applications/Gnarlyr Companion.app"
```

## Upgrade

```sh
brew upgrade --cask 0xdoublesharp/tap/gnarlyr-companion
```

## Uninstall

```sh
brew uninstall --cask gnarlyr-companion
```
