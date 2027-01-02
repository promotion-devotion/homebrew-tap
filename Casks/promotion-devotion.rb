cask "promotion-devotion" do
  arch arm: "arm64", intel: "x64"

  version "1.0.10"
  sha256 arm:   "892ee1ff538ced1ac7817118174d781eb5c74d735d34852b2641f379933215da",
         intel: "a9beb1ad3602418ed120847b560b663cccfd2ef77c2e93293419916a5f659712"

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
