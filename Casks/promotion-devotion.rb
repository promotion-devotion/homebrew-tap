cask "promotion-devotion" do
  arch arm: "arm64", intel: "x64"

  version "1.0.5"
  sha256 arm:   "02e08ef424ef70bce26c013f06b442a560ad4a19b3e19b9c84a0b53a401ff88a",
         intel: "8bc6f456913af3aebb9ffdbc96fc836e50a4fadab2b44af8d10ced77507f7ffb"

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
