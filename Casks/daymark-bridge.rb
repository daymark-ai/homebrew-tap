cask "daymark-bridge" do
  arch arm: "arm64"

  version "0.3.2"
  sha256 "43fba5f7be8b84075c7cacf5059c9f9496a54f6f269ee0e2880cf1bc29ce7bef"

  url "https://github.com/daymark-ai/bridge/releases/download/v#{version}/Daymark-Bridge-#{version}-#{arch}.dmg",
      verified: "github.com/daymark-ai/bridge/"
  name "Daymark Bridge"
  desc "Menu bar app that connects local cameras and NVRs to Daymark"
  homepage "https://daymark.so"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Daymark Bridge.app"

  zap trash: [
    "~/Library/Application Support/Daymark Bridge",
    "~/Library/Logs/Daymark Bridge",
    "~/Library/Preferences/so.daymark.bridge.plist",
  ]
end
