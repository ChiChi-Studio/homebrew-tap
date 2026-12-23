cask "cctoolify" do
  version "1.6.0,28"
  sha256 "eea60e7408e402fc73f6ee437fe6b707c9ead0e5760a1d2e8c3e00b559fb8993"

  url "https://github.com/ChiChi-Studio/cctoolify-releases/releases/download/v#{version.csv.first}/cctoolify-#{version.csv.first}-#{version.csv.second}.dmg"
  name "CCToolify"
  desc "Disk cleaner, port manager, network monitor and local proxy for developers"
  homepage "https://cctoolify.com/"

  livecheck do
    url "https://agdhtffdzkmqlqfggaxf.supabase.co/functions/v1/appcast/com.chichistudio.cctoolify"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "CCToolify.app"

  uninstall launchctl: "com.chichistudio.cctoolify.helper",
            quit:      "com.chichistudio.cctoolify"

  zap trash: [
    "~/Library/Application Support/com.chichistudio.cctoolify",
    "~/Library/Caches/com.chichistudio.cctoolify",
    "~/Library/HTTPStorages/com.chichistudio.cctoolify",
    "~/Library/Preferences/com.chichistudio.cctoolify.plist",
    "~/Library/Saved Application State/com.chichistudio.cctoolify.savedState",
  ]

  caveats <<~EOS
    Before uninstalling, turn off the network filter in CCToolify
    (Settings > Network) so macOS removes its system extension.
  EOS
end
