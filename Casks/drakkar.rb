cask "drakkar" do
  version "0.6.0"
  sha256 "0fbbbf7294554823ee22d917b3b37276a55a7534deba32f1b729c070f8b3e0c9"

  url "https://dl.drakkar.run/Drakkar-#{version}.dmg"
  name "Drakkar"
  desc "Agentic development environment with a terminal built on Ghostty"
  homepage "https://drakkar.run/"

  livecheck do
    url "https://drakkar.run/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Drakkar.app"

  zap launchctl: "dev.drakkar.automations",
      trash:     [
        "~/Library/Application Support/Drakkar",
        "~/Library/Caches/dev.drakkar",
        "~/Library/Caches/Drakkar",
        "~/Library/HTTPStorages/dev.drakkar",
        "~/Library/Logs/Drakkar",
        "~/Library/Preferences/dev.drakkar.plist",
        "~/Library/Saved Application State/dev.drakkar.savedState",
      ]
end
