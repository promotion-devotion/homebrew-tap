cask "promotion-devotion" do
  arch arm: "arm64", intel: "x64"

  version "1.0.8"
  sha256 arm:   "d194e13bfb27b948e80f7b08bcd4cfa55e1cb142c2b3473c1298508d82a47f84",
         intel: "185e90b45b50c1b97f68cc543a33bdf5252d434bbb197fc7e5c9fd0d2bceeca7"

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
