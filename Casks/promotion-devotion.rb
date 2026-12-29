cask "promotion-devotion" do
  arch arm: "arm64", intel: "x64"

  version "1.0.6"
  sha256 arm:   "40e8a5568229dede48520db62dfa860992f761cfc9b91eae188ae7e8dc3c1ea5",
         intel: "52d52c352926886d070aec1a84ef3cc359c0fac4046949a09aab4a28d8bef88b"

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
