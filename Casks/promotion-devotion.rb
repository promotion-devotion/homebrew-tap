cask "promotion-devotion" do
  arch arm: "arm64", intel: "x64"

  version "1.0.7"
  sha256 arm:   "b98f9a5c4e63d9e3c525e98561e6843495089d8fe8af77ee9f1bc3f2d9cbb45f",
         intel: "c1b6889fd7c2fcf640e06b5ef6657991dcc7d940cbca64226c737d6c268526e8"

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
