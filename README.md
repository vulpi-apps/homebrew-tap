# Vulpi Homebrew Tap

[![CI](https://github.com/vulpi-apps/homebrew-tap/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/vulpi-apps/homebrew-tap/actions/workflows/ci.yml)
[![Vulpi Release](https://img.shields.io/github/v/release/vulpi-apps/vulpi?include_prereleases&style=flat&color=EA580C&label=vulpi)](https://github.com/vulpi-apps/vulpi/releases/latest)

Official Homebrew tap for the [Vulpi](https://github.com/vulpi-apps/vulpi) CLI.

## Install

```bash
brew tap vulpi-apps/tap
brew install vulpi
```

## Platform Support

| Release | macOS (`arm64` / `x86_64`) | Linux (`x86_64`) | Linux (`arm64`) |
|---------|----------------------------|------------------|-----------------|
| `v0.14.0+` | Supported (`darwin-arm64`, `darwin-x86_64`) | Supported | Supported (`linux-arm64`) |
| `v0.13.0` | Not shipped | Supported | Not shipped |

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
(`repository_dispatch` `new-release`, daily `schedule`, or manual `workflow_dispatch` defaulting to `latest`):

```bash
gh workflow run "Update formula" --repo vulpi-apps/homebrew-tap
```

The workflow queries the GitHub Release assets for `v<version>`, resolves SHA-256
checksums for the macOS (`darwin-arm64`, `darwin-x86_64`) and Linux
(`linux-x86_64`, `linux-arm64`) tarballs, regenerates `Formula/vulpi.rb`, and opens
a release pull request from `release/<version>`.

### Checksum verification

Checksums are never computed from a bare download. `scripts/verify-release.sh`
fails closed unless all of the following hold for the release being packaged:

1. `SHA256SUMS` verifies against its Sigstore bundle (cosign keyless, signer is
   the `vulpi` release workflow).
2. Each archive matches its entry in `SHA256SUMS`.
3. Each archive's `.sigstore.json` bundle verifies with cosign.
4. Each archive's SLSA build provenance verifies with `gh attestation verify`.

The workflow only writes the digests that passed these checks, and CI re-runs the
same verification against the checksums committed in `Formula/vulpi.rb`. To check
a release by hand (needs `gh` and `cosign`):

```bash
scripts/verify-release.sh v0.16.11 vulpi-cli-v0.16.11-linux-x86_64.tar.gz
```

## Formulae

| Formula | Description |
|---------|-------------|
| `vulpi` | Official CLI for Vulpi, the cross-platform app framework in V |
