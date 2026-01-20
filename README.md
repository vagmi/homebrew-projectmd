# homebrew-projectmd

Custom Homebrew tap for [ProjectMD](https://github.com/vagmi/projectmd).

## Installation

To add this tap and install ProjectMD, run:

```bash
brew tap vagmi/projectmd
brew install projectmd
```

## Updating

Homebrew will check for updates when you run `brew update`. To upgrade ProjectMD specifically:

```bash
brew upgrade projectmd
```

## Development and Maintenance

This repository contains a GitHub Action to automate formula updates.

### Updating to a New Version

When a new release is created in the main [ProjectMD repository](https://github.com/vagmi/projectmd):

1. Go to the **Actions** tab in this repository.
2. Select the **Update Formula** workflow.
3. Click **Run workflow** and enter the new version number (e.g., `0.1.1`).
4. The action will automatically download the release binaries, calculate their SHA256 hashes, and update the formula.
