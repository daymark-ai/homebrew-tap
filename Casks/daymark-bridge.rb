cask "daymark-bridge" do
  arch arm: "arm64"

  version "0.3.1"
  sha256 "2a5041b5ed4fa0d38e8b41e97447a3b38b02fa84462921b686754ce6354f25c7"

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
