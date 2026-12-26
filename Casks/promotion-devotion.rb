cask "promotion-devotion" do
  arch arm: "arm64", intel: "x64"

  version "1.0.4"
  sha256 arm:   "0231ad4c473e43d3af02a30f60d020bc2ba1c85e4e15b4d81d97733938f995e8",
         intel: "7d3b215bb98389a285799583f84580b1e14e1ac1890c3f63fd03a46965bed814"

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
