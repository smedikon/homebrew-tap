# Homebrew Tap for QuickCast

Official Homebrew Cask tap for [QuickCast](https://github.com/smedikon/QuickCast) (macOS 13+ Universal cask; unified macOS & Windows repository) — a free, 100% local screen & camera recorder with a built-in non-destructive MP4/GIF editor.

## Install

```bash
brew tap smedikon/tap
brew trust smedikon/tap
brew install --cask smedikon/tap/quickcast
```

This installs `QuickCast.app` into `/Applications` and clears the Gatekeeper quarantine attribute automatically. *(On Homebrew < 7, skip `brew trust smedikon/tap`.)*

## Upgrade

```bash
brew upgrade --cask quickcast
```

## Uninstall

```bash
brew uninstall --cask quickcast
```

To also remove local app preferences and saved state:

```bash
brew uninstall --cask --zap quickcast
```
