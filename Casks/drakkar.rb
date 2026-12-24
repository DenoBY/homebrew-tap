cask "drakkar" do
  version "0.11.0"
  sha256 "31eface4e9e6185909305ddbe7c93365d199c6a1c8458834f934a3264143fedd"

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
