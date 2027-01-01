# sql-hkr/tap

A [Homebrew](https://brew.sh) tap for [Shaku](https://github.com/sql-hkr/shaku), a light and fast 2D CAD program with a command line, which
reads and writes the files of Jw_cad and lets AI draw.

## Install

Needs a Mac with Apple silicon.

```bash
brew install --cask sql-hkr/tap/shaku
```

This installs the app and the command `shaku`. Shaku is not signed yet, so macOS blocks it the first time: try to open it, then go to
System Settings → Privacy & Security and choose Open Anyway.

If you have installed Shaku from the disk image before, move the app to the Trash first. Settings and drawings stay.

## Update

Quit Shaku, then:

```bash
brew update
brew upgrade --cask shaku
```

A new version arrives here within a day of its release. macOS may ask again whether to open it.

## Uninstall

```bash
brew uninstall --cask shaku
```

Settings, copies for recovery and earlier versions of drawings stay. To move them to the Trash as well, add `--zap`.

## Problems

Problems with the installation belong in the [issues here](https://github.com/sql-hkr/homebrew-tap/issues), those with the program in the
[issues of Shaku](https://github.com/sql-hkr/shaku/issues).

## Licence

[GPL-3.0](LICENSE), like Shaku.
