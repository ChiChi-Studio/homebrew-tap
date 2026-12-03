# ChiChi Studio Homebrew Tap

Homebrew casks for ChiChi Studio apps.

## CCToolify

Disk cleaner, port manager and network connection monitor for developers. https://cctoolify.com

Install:

```sh
brew install --cask chichi-studio/tap/cctoolify
```

CCToolify updates itself (Sparkle), so `brew upgrade` leaves it alone unless you run `brew upgrade --greedy`.

Uninstall (first turn off the network filter in CCToolify, Settings > Network, so macOS removes its system extension):

```sh
brew uninstall --cask cctoolify
# also remove settings, caches and scan results:
brew uninstall --zap --cask cctoolify
```

Requires macOS 15 (Sequoia) or later. Apple silicon and Intel.
