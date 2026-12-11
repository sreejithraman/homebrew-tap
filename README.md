# Sreejith Raman's Homebrew Tap

Homebrew casks maintained by Sreejith Raman.

```sh
brew tap sreejithraman/tap
```

## Botto

Native Mac companion and local T3 engine host for Botto (Apple Silicon, macOS 15+).

- **Beta channel:**
  ```sh
  brew install --cask sreejithraman/tap/botto@beta
  ```
- **Stable channel** (once promoted):
  ```sh
  brew install --cask sreejithraman/tap/botto
  ```

See [sreejithraman/Botto](https://github.com/sreejithraman/Botto) for details and release notes.

## Snip Snap

- **Stable channel:**
  ```sh
  brew install --cask sreejithraman/tap/snip-snap
  ```
- **Beta channel:**
  ```sh
  brew install --cask sreejithraman/tap/snip-snap@beta
  ```

See [sree.world/snip-snap](https://sree.world/snip-snap) for app details and release status.

## Morse

Local dictation for Apple Silicon Macs running macOS 15 or later.

```sh
brew install --cask sreejithraman/tap/morse
```

The cask installs the DMG from [Morse's GitHub releases](https://github.com/minor-inventions/morse-releases/releases).
Morse checks for in-app updates through Sparkle. The **Update Morse cask** workflow checks
the latest stable release daily and pins its version and SHA-256. It can also be run from
this tap's Actions tab to pick up a release sooner.
