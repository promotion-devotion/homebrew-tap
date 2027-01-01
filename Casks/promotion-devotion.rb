cask "promotion-devotion" do
  arch arm: "arm64", intel: "x64"

  version "1.0.9"
  sha256 arm:   "015a35190d6a9ddac281896a472f29ac5a96cdfd40b0ca34fc0af0c38dc4ea05",
         intel: "352a101d36a9aa551a0689e0e5ff74bbe35baec3ba6e53e99eeaa87396803401"

  url "https://github.com/promotion-devotion/homebrew-tap/releases/download/v#{version}/Promotion-Devotion-#{version}-mac-#{arch}.dmg"
  name "Promotion Devotion"
  desc "Consulting engagements, time tracking, billing, and client operations desktop app"
  homepage "https://www.promotiondevotion.com/download"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Promotion Devotion.app"

  zap trash: [
    "~/Library/Application Support/Promotion Devotion",
    "~/Library/Caches/com.promotiondevotion.desktop",
    "~/Library/Preferences/com.promotiondevotion.desktop.plist",
    "~/Library/Saved Application State/com.promotiondevotion.desktop.savedState",
  ]
end
