cask "promotion-devotion" do
  arch arm: "arm64", intel: "x64"

  version "1.0.3"
  sha256 arm:   "8273d67ffad543ee4c831eaf17d78ca8282032d630c110ba355156e5dd337008",
         intel: "6d5a43db1c257e9e762109711dd1a49482d06bd9bcddd8b93eab40d1b651e802"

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
