# sql-hkr/tap

A [Homebrew](https://brew.sh) tap for the programs of [sql-hkr](https://github.com/sql-hkr).

| Name | Program | Needs |
|---|---|---|
| `shaku` | [Shaku](https://github.com/sql-hkr/shaku), a light and fast 2D CAD program \* | macOS, Apple silicon |

\* Not signed yet, so macOS blocks it the first time: try to open it, then go to System Settings → Privacy & Security and choose Open Anyway.
macOS may ask again after an update.

## Install

With a name from the table:

```bash
brew install --cask sql-hkr/tap/shaku
```

If you have installed the app in another way before, move it to the Trash first. Your settings stay.

In a `Brewfile`:

```ruby
tap "sql-hkr/tap"
cask "sql-hkr/tap/shaku"
```

## Update

Quit the app, then:

```bash
brew update
brew upgrade --cask shaku
```

New versions arrive here within a day of their release.

## Uninstall

```bash
brew uninstall --cask shaku
```

Your settings stay. To move them to the Trash as well, with all that the app keeps beside them, add `--zap`.

## Problems

Problems with the installation belong in the [issues here](https://github.com/sql-hkr/homebrew-tap/issues), those with a program in the
issues of its own repository.

## Licence

[BSD-2-Clause](LICENSE) for the files here, like Homebrew, from which the workflows come. Each program has its own licence.
