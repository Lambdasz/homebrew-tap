# Homebrew tap

Homebrew tap for [Aerial Analytics Platform](https://github.com/Lambdasz/Aerial-Analytics-Platform): a
cask for the macOS disk image (`*_universal.dmg`) from its GitHub releases.

```bash
brew install --cask lambdasz/tap/aerial-analytics-platform
```

Recent Homebrew versions ask to trust a third-party tap first (`brew trust lambdasz/tap`).

The app is ad-hoc signed but not notarized: macOS blocks the first launch. Open **System Settings →
Privacy & Security** and choose **Open Anyway** (the cask prints the same note).

`.github/workflows/update-cask.yml` checks for a new release every six hours and commits the new
`version` and `sha256` once the `.dmg` is uploaded. It can also be run by hand from the Actions tab.

Check the cask after editing it:

```bash
brew style lambdasz/tap
brew audit --cask --strict --online lambdasz/tap/aerial-analytics-platform
```
