# ChiChi Studio Homebrew Tap

Homebrew casks for ChiChi Studio apps.

## CCToolify

<p align="center">
  <a href="https://cctoolify.com"><img src="assets/og-image.png" alt="CCToolify: Disk, Ports, Network and Local Proxy for Mac developers" width="800"></a>
</p>

CCToolify is a macOS toolkit for developers by ChiChi Studio. It frees disk space taken by developer caches, shows which apps hold your ports, lets you control which apps can reach the network, and records your apps' API calls through a local proxy so you can replay them in Postman or JMeter. https://cctoolify.com

### Install

```sh
brew install --cask chichi-studio/tap/cctoolify
```

Builds are signed with a Developer ID and notarized by Apple. Prefer a DMG? [Download the latest release](https://github.com/ChiChi-Studio/cctoolify-releases/releases/latest/download/CCToolify.dmg).

CCToolify updates itself (Sparkle), so `brew upgrade` leaves it alone unless you run `brew upgrade --greedy`.

### Features

- **Smart Clean**: finds caches and build leftovers from Xcode, simulators, Android, package managers and Docker. You choose what goes; deletes go to the Trash and can be undone, and data from running apps is skipped.
- **Explore**: Folders and Largest Files views show where the rest of your disk space went.
- **Listening Ports**: lists listening ports grouped by app, names Docker containers, and frees a port in one click.
- **Network**: shows connections by app, applies allow and block rules, and can ask before new connections.
- **Local Proxy**: shows the HTTP and HTTPS requests your apps send through it, with the app that sent each one. HTTPS is decrypted only for the hosts you choose, using a root certificate made on your Mac. Search, filter and inspect requests, and copy any of them as cURL. One switch makes it the macOS proxy, and the Connect menu sets up the terminal, the iOS Simulator and the Android Emulator.
- **Record Session and Flows**: record only the apps and endpoint regex you pick, then Build Flow turns the recording into an ordered API flow, with tokens, IDs and cookies passed from one step to the next. Export it as a Postman collection and environment, or a JMeter test plan.
- **Menu bar companion**: Disk, Ports and Network tabs. The icon shows a signal while the Local Proxy is listening. Disk has a pinned watch list and low-space alerts; Ports lists your dev servers, databases and Docker with Open and Stop; Network shows filter status, what was blocked in the last hour and the busiest apps. Optionally shows free space and your dev tool port count next to the icon.

### System requirements

- macOS 15 (Sequoia) or later
- Apple silicon or Intel Mac (universal build)
- The Network feature needs its network extension turned on: System Settings › General › Login Items & Extensions › Network Extensions › CCToolify
- HTTPS decryption in the Local Proxy needs its root certificate trusted in your Keychain. You can export or remove the certificate at any time from Settings › Local Proxy

### Privacy

CCToolify has no account, analytics or telemetry. The Local Proxy listens on 127.0.0.1 only, and what it captures stays on your Mac: nothing is sent to ChiChi Studio.

### Trial and license

Free 7-day trial, then a limited mode until a license is activated: disk sizes stay visible, and the Local Proxy keeps capturing, recording sessions and building flows. HTTPS decryption, the macOS proxy switch and Postman/JMeter export need a license.

- **$19.99, one-time payment.** No subscription. One license works on 2 Macs.
- Buy: https://cctoolify.com/pricing. Your license key arrives by email. Enter it in CCToolify to unlock.
- Lost your key? https://cctoolify.com/recover emails it again to the address you bought with.
- Questions: https://cctoolify.com/contact

### Uninstall

First turn off the network filter in CCToolify (Settings > Network) so macOS removes its system extension.

```sh
brew uninstall --cask cctoolify
# also remove settings, caches and scan results:
brew uninstall --zap --cask cctoolify
```

### Security

See [SECURITY.md](SECURITY.md) to report a vulnerability. License: [LICENSE](LICENSE).
