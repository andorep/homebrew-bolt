# Bolt Homebrew Tap

Official Homebrew tap for **Bolt** — a fast, native macOS Bruno-compatible (`.bru`) API client and CLI (`bolt-cli`).

## Requirements

- macOS 26 (Tahoe) or later
- Apple Silicon (`arm64`)

## Install

```sh
brew tap andorep/bolt
brew trust andorep/bolt
brew install --cask andorep/bolt/bolt
```

This installs:
- **Bolt.app** in `/Applications`
- **`bolt-cli`** symlinked into your `PATH`

> **Note:** Bolt is currently ad-hoc signed (not Apple-notarized). If macOS Gatekeeper blocks it on first launch, run once:
> ```sh
> xattr -dr com.apple.quarantine /Applications/Bolt.app
> ```

## Upgrade

```sh
brew upgrade --cask andorep/bolt/bolt
```

## Uninstall

```sh
brew uninstall --cask bolt
```
