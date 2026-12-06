# Homebrew Tap for QuickCast

Official Homebrew Cask tap for [QuickCast](https://github.com/smedikon/QuickCast) (macOS 13+ Universal cask; unified macOS & Windows repository) — a free, 100% local screen & camera recorder with a built-in non-destructive MP4/GIF editor.

## Install / Reinstall

```bash
brew tap smedikon/tap
brew trust smedikon/tap 2>/dev/null || true
brew reinstall --cask --force smedikon/tap/quickcast
```

This installs `QuickCast.app` into `/Applications` and clears the Gatekeeper quarantine attribute automatically. Using `reinstall --cask --force` works cleanly on fresh installs, manual `.dmg` overwrites, and recovery if `QuickCast.app` was previously moved to Trash while an older Homebrew receipt remained in Caskroom.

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
