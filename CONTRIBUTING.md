# Maintaining the DoubleSharp tap

The tap packages public DoubleSharp releases. Each formula in [`Formula/`](Formula/) installs a command-line tool. Each cask in [`Casks/`](Casks/) installs a desktop app.

## Add or update a package

1. Start with an upstream release that has public, versioned downloads. Confirm the bundled executable or app name, supported platforms, and minimum OS version.
2. Set the package version and point each URL at its tagged release asset. Download each file and compare its SHA-256 with the upstream release digest. Use the verified hashes in the formula or cask.
3. For a formula, add a `test do` block that exercises the installed command without modifying the user's configuration. For a cask, verify that Homebrew installs the expected app and that its platform requirements match the bundle.
4. Update the [package catalog](README.md#packages) when a package, supported platform, or install command changes. Add any package-specific setup to the [usage guide](docs/usage.md).

## Test a change

Use a disposable Homebrew environment. From a clone of this repository, with no copy of this tap registered in that environment, point Homebrew at the branch under test.

```sh
brew tap 0xdoublesharp/tap "$PWD"
```

For a formula change, replace `abi-typegen` with the formula you changed.

```sh
brew install 0xdoublesharp/tap/abi-typegen
brew style --formula 0xdoublesharp/tap/abi-typegen
brew test 0xdoublesharp/tap/abi-typegen
```

For a cask change, replace `copied-md-desktop` with the cask you changed. Use a supported Mac and launch the installed app before removing it.

```sh
brew install --cask 0xdoublesharp/tap/copied-md-desktop
brew style --cask 0xdoublesharp/tap/copied-md-desktop
brew uninstall --cask 0xdoublesharp/tap/copied-md-desktop
```

Homebrew clones a local tap. Commit changes in your test branch before tapping it, or untap and tap the updated branch before repeating the checks. Include the upstream release link and the platforms you tested in your pull request.
