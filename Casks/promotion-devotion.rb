cask "promotion-devotion" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "fce3b352f9fd7edde523536a64f82676b3a75a8b0aa456b353d16bc67680aec4",
         intel: "429e31a49b7c80f48033d3c618359aa40deddf7f7e0c996a7991dc8263dcc01b"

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
