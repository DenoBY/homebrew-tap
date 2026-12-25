cask "drakkar" do
  version "0.11.1"
  sha256 "046d5bb78f5dd754e94fa5558060b1680140b33d2c5ef6f82f802d52992391d1"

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
