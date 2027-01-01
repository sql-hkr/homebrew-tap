# homebrew-tap: instructions for agents

A Homebrew tap for the programs of [sql-hkr](https://github.com/sql-hkr). It holds only how to install them: what is wrong with a program is
mended in its own repository. Prefer Homebrew's own tools to scripts of our own, the smaller change and the fewer words.

## Rules

- **Everything is in English**: files, comments, commits, issues and pull requests.
- **Only published releases of our own repositories.** No drafts, no other addresses.
- **Never write a version or a checksum by hand.** `brew bump-cask-pr` takes both from the release, and `autobump.yml` runs it.
- **Never get around Gatekeeper**, neither in a cask nor as advice. The cask of an app that is not signed says in its `caveats` how to
  allow it in System Settings, and the README marks it. Take both out when the app is signed.
- **Never lose work.** An update must not close a window with unsaved work, so an app that does not save by itself gets no `uninstall quit:`.
  Only `zap` touches settings and data, and with `trash:`, not `delete:`.
- **On a person's Mac, never run `brew test-bot` and never uninstall with `--zap`.** With `--cleanup` the first removes apps with their
  settings. They are for the machines of GitHub.
- **No tokens of people.** The workflows use only the token that GitHub gives to each run.

## Where things are

| File | Contents |
|---|---|
| `Casks/` | one cask per app; the file has the name of the cask |
| `audit_exceptions/github_prerelease_allowlist.json` | casks whose releases on GitHub may be marked as pre-releases |
| `.github/workflows/tests.yml` | checks the style, and audits, installs and uninstalls every cask, on pushes to `main` and pull requests |
| `.github/workflows/autobump.yml` | every day: looks for new versions and opens a pull request for each, with its test |
| `.github/dependabot.yml` | keeps the actions up to date, which are pinned to commits |

The workflows come from `brew tap-new` and find the casks by themselves. `main` takes only pull requests that have passed `test-bot` and that a
person has approved. A version whose pull request was closed is not proposed again; when a newer one comes, close the older pull request.

## Adding a program

1. Write `Casks/NAME.rb` with an existing one as the model. Homebrew finds new versions by the tags of GitHub releases; write a `livecheck`
   only if that gives a wrong one. If `homebrew/cask` has the name already, choose another.
2. If its releases are marked as pre-releases, add it to `audit_exceptions/github_prerelease_allowlist.json`.
3. Add a line to the table in `README.md`.
4. Try it with the commands below.

The first program without an app needs `Formula/` and the parts for formulae and bottles that `brew tap-new` puts into the workflows.

## Commands

```bash
brew style Casks/NAME.rb
brew tap sql-hkr/tap "$PWD"                                      # a copy of the last commit, so commit first
brew trust --cask sql-hkr/tap/NAME
brew audit --cask --online sql-hkr/tap/NAME
brew install --cask --appdir="$(mktemp -d)" sql-hkr/tap/NAME     # leaves an app in /Applications alone
brew uninstall --cask NAME && brew untap sql-hkr/tap
gh workflow run autobump.yml                                     # look for new versions now
```

- If the person has the tap or the program from it already, ask before you take it away for a trial.
- GitHub turns off the daily run after 60 days without a commit here and sends an e-mail. `gh workflow enable autobump.yml` turns it on again.
