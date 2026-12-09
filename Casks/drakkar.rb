cask "drakkar" do
  version "0.3.1"
  sha256 "c2e26a1bbfa7d089b2d89a8e913e1846f84e36647810c0a9267bb967cfa661fe"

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
