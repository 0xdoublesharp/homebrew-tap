# Using the DoubleSharp tap

## Browse and inspect packages

```sh
brew tap 0xdoublesharp/tap
brew tap-info 0xdoublesharp/tap
```

Use `--cask` for desktop apps. The [package catalog](../README.md#packages) lists the full install commands and supported platforms.

On Homebrew versions with [tap trust](https://docs.brew.sh/Tap-Trust), installing a fully qualified package trusts it. To inspect an uninstalled package, trust it first if Homebrew asks.

```sh
brew trust --formula 0xdoublesharp/tap/cargo-steward
brew info 0xdoublesharp/tap/cargo-steward

brew trust --cask 0xdoublesharp/tap/copied-md-desktop
brew info --cask 0xdoublesharp/tap/copied-md-desktop
```

## Get started

- **ABI Typegen** runs as `abi-typegen`. See the [quick start](https://github.com/0xdoublesharp/abi-typegen#quick-start) to generate bindings from an ABI file.
- **Cargo Steward** runs as `cargo-steward` or, with Cargo installed, `cargo steward`. Run `cargo steward setup` when you're ready to configure Cargo's build wrapper and automatic cleanup. See the [setup guide](https://github.com/0xdoublesharp/cargo-steward/blob/main/docs/install.md#first-time-setup).
- **copied.md CLI** runs as `copied-md`. Try `copied-md targets` for the available output formats.
- **copied.md Desktop** installs `copied.md.app`. Open it to configure the menu bar app and its clipboard shortcuts.
- **Doublcov** runs as `doublcov`. To build a report from existing coverage data, run `doublcov build --lcov lcov.info --no-open` from your project directory.
- **Gnarlyr Companion** installs `Gnarlyr Companion.app`. Follow the [Companion guide](https://gnarlyr.com/companion.html) to set up your player.

## Open a Mac app for the first time

The copied.md Desktop release and Gnarlyr Companion beta builds use ad hoc signatures. If macOS blocks an app you installed from this tap, attempt to open it once, then go to **System Settings → Privacy & Security** and choose **Open Anyway** if offered.

## Upgrade or remove a package

```sh
brew update
brew upgrade 0xdoublesharp/tap/copied-md
brew upgrade --cask 0xdoublesharp/tap/copied-md-desktop
```

Use `brew uninstall` with the same package name and `--cask` flag you used to install it.

```sh
brew uninstall 0xdoublesharp/tap/copied-md
brew uninstall --cask 0xdoublesharp/tap/copied-md-desktop
```

Before removing Cargo Steward, follow its [uninstall instructions](https://github.com/0xdoublesharp/cargo-steward/blob/main/docs/install.md#uninstall) if you configured it as your Cargo wrapper or installed any of its integrations. After removing all packages from this tap, run `brew untap 0xdoublesharp/tap` to remove the tap itself.

## Report a problem

If a command runs a copy installed by a different package manager, use `command -v` to see which copy your shell found. The tap's executable is in the `bin` directory under `brew --prefix`.

If Homebrew cannot find a package, run `brew update` and try the fully qualified name from the [catalog](../README.md#packages). If Homebrew reports a checksum mismatch, include the package name and the error when you [open an issue](https://github.com/0xdoublesharp/homebrew-tap/issues/new).

For other tap issues, include the command you ran, the full error, and the OS and CPU architecture shown by `brew config`. Use the upstream project’s tracker for bugs in an installed tool or app.
