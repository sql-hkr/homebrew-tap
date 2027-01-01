# homebrew-tap: instructions for agents

A Homebrew tap with the cask of [Shaku](https://github.com/sql-hkr/shaku), a 2D CAD program. It holds no code of Shaku: what is wrong
with the program is mended there. Prefer Homebrew's own tools to scripts of our own, the smaller change and the fewer words.

## Rules

- **Everything is in English**: files, comments, commits, issues and pull requests.
- **Never write a version or a checksum by hand.** `brew bump-cask-pr` takes both from a published release, and `autobump.yml` runs it.
- **Only published releases of `sql-hkr/shaku`.** No drafts, no other addresses.
- **Never get around Gatekeeper**, neither in the cask nor as advice. Shaku is not signed yet, so the cask and the README say how to allow
  it in System Settings. Take both out when it is signed ([sql-hkr/shaku#5](https://github.com/sql-hkr/shaku/issues/5)).
- **Never lose a drawing.** The cask has no `uninstall quit:`, as an update would close a window with an unsaved drawing. Only `zap`
  touches `~/Library/Application Support/shaku`, which also holds earlier versions of drawings, and it moves them to the Trash.
- **On a person's Mac, never run `brew test-bot` and never uninstall with `--zap`.** With `--cleanup` the first removes the app with its
  settings. They are for the machines of GitHub.
- **No tokens of people.** The workflows use only the token that GitHub gives to each run.

## Where things are

| File | Contents |
|---|---|
| `Casks/shaku.rb` | the cask. It needs no `livecheck`: Homebrew finds new versions by the tags |
| `audit_exceptions/github_prerelease_allowlist.json` | lets the audit accept releases marked as early, as all are before 1.0 |
| `.github/workflows/tests.yml` | checks the style, audits, installs and uninstalls, on every push and pull request |
| `.github/workflows/autobump.yml` | every day: looks for a new version, changes the cask, tests it and pushes it to the same branch |
| `.github/dependabot.yml` | keeps the actions up to date, which are pinned to commits |

The workflows come from `brew tap-new`. The one for bottles is left out, as casks have none. A new version goes to `main` without a pull
request: its release has already been looked at and published by a person, and a pull request by GitHub's token runs no test until someone allows it.

## Commands

```bash
brew style Casks/shaku.rb
brew tap sql-hkr/tap "$PWD"                                                     # a copy of the last commit, so commit first
brew audit --cask --online sql-hkr/tap/shaku
brew install --cask --appdir="$(mktemp -d)" sql-hkr/tap/shaku                   # leaves an app in /Applications alone
brew uninstall --cask shaku && brew untap sql-hkr/tap
gh workflow run autobump.yml                                                    # look for a new version now
```

- If the tap is there already, `brew untap sql-hkr/tap` comes first, and the last line takes away what the person had installed: ask before.
- GitHub turns off the daily run after 60 days without a commit here and sends an e-mail. `gh workflow enable autobump.yml` turns it on again.
