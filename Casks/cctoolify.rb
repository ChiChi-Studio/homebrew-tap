cask "cctoolify" do
  version "1.0.2,6"
  sha256 "22ec120988f6412c630defcff4d4b318cb43d02ff00a533182a7ce15fa04ccfd"

  url "https://github.com/ChiChi-Studio/cctoolify-releases/releases/download/v#{version.csv.first}/cctoolify-#{version.csv.first}-#{version.csv.second}.dmg",
      verified: "github.com/ChiChi-Studio/cctoolify-releases/"
  name "CCToolify"
  desc "Disk cleaner, port manager and network connection monitor for developers"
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
