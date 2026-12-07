cask "drakkar" do
  version "0.2.0"
  sha256 "8b0e6084876c0753f7d9701b8a1e1042c85ebd13875181289bbd3a8d19c619c1"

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
