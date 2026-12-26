cask "explorateur" do
  version "1.4"
  sha256 "ec7cc4267da942ac7c9c61f79ba47670de97ac7decfdbbf77ae246285772805a"

  url "https://github.com/webselect/explorateur-mac/releases/download/v#{version}/Explorateur.dmg"
  name "Explorateur"
  desc "Windows-style file explorer"
  homepage "https://explorateur.andreparent.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Explorateur.app"

  uninstall quit: "io.github.webselect.explorateur"

  zap trash: [
    "~/Library/Application Support/Explorateur",
    "~/Library/Caches/io.github.webselect.explorateur",
    "~/Library/HTTPStorages/io.github.webselect.explorateur",
    "~/Library/LaunchAgents/io.github.webselect.explorateur.plist",
    "~/Library/Preferences/io.github.webselect.explorateur.plist",
  ]

  caveats <<~EOS
    Explorateur is not notarized by Apple yet, so macOS blocks the first launch.
      macOS 15 or later: open it, click "Done", then go to
        System Settings > Privacy & Security > Open Anyway
      macOS 14: right-click the app > Open
  EOS
end
