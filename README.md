# ChiChi Studio Homebrew Tap

Homebrew casks for ChiChi Studio apps.

## CCToolify

Disk cleaner, port manager and network connection monitor for developers. https://cctoolify.com

Install:

```sh
brew install --cask chichi-studio/tap/cctoolify
```

### License

CCToolify is free to try for 7 days. After the trial it shows sizes only until you add a license.

- **$19.99, one-time payment.** No subscription. One license works on 2 Macs.
- Buy: https://cctoolify.com/pricing. Your license key arrives by email. Enter it in CCToolify to unlock.
- Lost your key? https://cctoolify.com/recover emails it again to the address you bought with.
- Questions: https://cctoolify.com/contact

CCToolify updates itself (Sparkle), so `brew upgrade` leaves it alone unless you run `brew upgrade --greedy`.

Uninstall (first turn off the network filter in CCToolify, Settings > Network, so macOS removes its system extension):

```sh
brew uninstall --cask cctoolify
# also remove settings, caches and scan results:
brew uninstall --zap --cask cctoolify
```

Requires macOS 15 (Sequoia) or later. Apple silicon and Intel.
