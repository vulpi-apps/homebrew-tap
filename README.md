# Vulpi Homebrew Tap

Official Homebrew tap for the [Vulpi](https://github.com/vulpi-apps/vulpi) CLI.

## Install

```bash
brew tap vulpi-apps/tap
brew install vulpi
```

## Platform Support

| Release | macOS (`arm64` / `x86_64`) | Linux (`x86_64`) | Linux (`arm64`) |
|---------|----------------------------|------------------|-----------------|
| `v0.13.0` | Planned (`v0.14.0+`) | Supported | Planned (`v0.14.0+`) |
| `v0.14.0+` | Multi-OS via release dispatch | Supported | Multi-OS via release dispatch |

## Usage

```bash
vulpi --help
vulpi info
vulpi doctor
```

## Other Channels

| Channel | How |
|---------|-----|
| GitHub Releases | [vulpi-apps/vulpi releases](https://github.com/vulpi-apps/vulpi/releases) |
| Arch Linux AUR | [`vulpi-apps/aur-package`](https://github.com/vulpi-apps/aur-package) (`vulpi`, `vulpi-bin`) |
| Source | Build from [vulpi-apps/vulpi](https://github.com/vulpi-apps/vulpi) |

## Automated Formula Updates

New `vulpi` releases update `Formula/vulpi.rb` via
[`.github/workflows/update-formula.yml`](.github/workflows/update-formula.yml)
(`repository_dispatch` `new-release` or manual `workflow_dispatch`):

```bash
gh workflow run "Update formula" --repo vulpi-apps/homebrew-tap -f version=0.14.0
```

The workflow queries the GitHub Release assets for `v<version>`, resolves SHA-256
checksums for all available macOS (`darwin-arm64`, `darwin-x86_64`) and Linux
(`linux-x86_64`, `linux-arm64`) tarballs, regenerates `Formula/vulpi.rb`, and opens
a release pull request from `release/<version>`.

## Formulae

| Formula | Description |
|---------|-------------|
| `vulpi` | Official CLI for Vulpi, the cross-platform app framework in V |
