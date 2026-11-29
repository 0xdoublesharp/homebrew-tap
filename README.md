<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/doublesharp-dark.svg">
    <img src="assets/doublesharp-light.svg" width="420" height="90" alt="DoubleSharp">
  </picture>
</p>

<h1 align="center">DoubleSharp Homebrew Tap</h1>

<p align="center">Install and update DoubleSharp command-line tools and Mac apps with Homebrew.</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#packages">Packages</a> ·
  <a href="docs/usage.md">Usage and troubleshooting</a> ·
  <a href="CONTRIBUTING.md">Packaging guide</a>
</p>

## Install

With [Homebrew](https://brew.sh/) installed, pick a package below. Homebrew adds the tap automatically when you use a fully qualified package name.

```sh
brew install 0xdoublesharp/tap/abi-typegen
```

## Packages

| Package | What it does | Platforms | Install |
| --- | --- | --- | --- |
| [ABI Typegen](https://github.com/0xdoublesharp/abi-typegen) | Generate typed bindings from Solidity ABIs. | macOS, Linux | `brew install 0xdoublesharp/tap/abi-typegen` |
| [Cargo Steward](https://github.com/0xdoublesharp/cargo-steward) | Manage Cargo build output and reclaim space from stale artifacts. | macOS, Linux | `brew install 0xdoublesharp/tap/cargo-steward` |
| [copied.md CLI](https://github.com/0xdoublesharp/copied.md#cli-and-mcp) | Convert Markdown to rich text, HTML, or formats for apps like Slack and Telegram. | macOS, Apple Silicon | `brew install 0xdoublesharp/tap/copied-md` |
| [copied.md Desktop](https://github.com/0xdoublesharp/copied.md#desktop) | Convert clipboard text from the menu bar or with a keyboard shortcut. | macOS 13.5+, Apple Silicon | `brew install --cask 0xdoublesharp/tap/copied-md-desktop` |
| [Doublcov](https://github.com/0xdoublesharp/doublcov) | Turn LCOV data into browsable reports that show uncovered code. | macOS, Linux | `brew install 0xdoublesharp/tap/doublcov` |
| [Gnarlyr Companion](https://gnarlyr.com/companion.html) | Build a music library and manage Gnarlyr firmware on the full-size SNOWSKY ECHO. | macOS 13+, Apple Silicon | `brew install --cask 0xdoublesharp/tap/gnarlyr-companion` |

Packages listed for both macOS and Linux support ARM64 and x86-64. Linux binaries use glibc. Homebrew's own system requirements also apply.

## Keep packages up to date

```sh
brew update
brew upgrade 0xdoublesharp/tap/abi-typegen
brew upgrade --cask 0xdoublesharp/tap/gnarlyr-companion
```

See the [usage guide](docs/usage.md) for first-run setup, macOS app approvals, and uninstalling. Use the [tap issue tracker](https://github.com/0xdoublesharp/homebrew-tap/issues) for Homebrew packaging problems. For problems using a tool or app, open an issue in its project repository.
