# VenelX Studio

Build, test and release iOS and Android apps from your own computer. This repository holds the downloads for Mac,
Windows and Linux, and the Homebrew cask. The app's source isn't here.

- Builds on a GitHub push, a pull request, every night, or when you or your AI tool ask for one
- Test links for phones, then TestFlight, the App Store and Google Play
- Code, builds and store keys stay on your computer

[Website](https://www.venelx.com) · [Docs](https://docs.venelx.com) · [Pricing](https://www.venelx.com/pricing): free for 14 days, no card

## Install

**Download:** choose Mac, Windows or Linux on [venelx.com/download](https://www.venelx.com/download), or take a file from
[Releases](https://github.com/VenelX/homebrew-tap/releases).

**Homebrew (Mac):**

```bash
brew tap venelx/tap
brew trust venelx/tap
brew install --cask venelx
```

Homebrew asks you to trust a tap before it installs anything from it (`brew trust`), once per Mac. After that,
`brew install --cask venelx/tap/venelx` also works.

Update with `brew upgrade --cask venelx`; remove with `brew uninstall --cask venelx` (add `--zap` to also delete
its settings and data).

The Mac app needs macOS 15 or later, on Apple silicon or Intel. iPhone builds need a Mac; Android builds work on all three.

### First open

The Mac app is signed and notarized by Apple, so it opens normally. The Windows app isn't Authenticode-signed yet, so
SmartScreen asks once: **More info**, then **Run anyway**.

## Releases

VenelX Studio is in beta, so releases are marked as pre-releases. Each one lists its files with a `SHA256SUMS` file to
check a download against, signed with the [VenelX release key](https://www.venelx.com/venelx-release-key.asc).
