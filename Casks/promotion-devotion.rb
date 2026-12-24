cask "promotion-devotion" do
  arch arm: "arm64", intel: "x64"

  version "1.0.1"
  sha256 arm:   "6a0e9babe397bcf954587c554943ed852d28796c5b603898308b90d8d649d292",
         intel: "38807d77ca0fe9b8cb77a831ee1e954b6835eb50007a08eaca8dc977f3287399"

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
