cask "botto@beta" do
  version "0.2.0-beta.2"
  sha256 "c171c8dfe05cc0f1a5f7c96aa2505f2d0f3ab0298cc89834ef5c5072d8ef4fe6"

  url "https://github.com/sreejithraman/Botto/releases/download/v0.2.0-beta.2/Botto-0.2.0-beta.2.zip"
  name "Botto Beta"
  desc "Mac companion and local T3 engine host for Botto (beta channel)"
  homepage "https://github.com/sreejithraman/Botto"

  auto_updates true
  conflicts_with cask: "botto"
  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Botto.app"

  zap trash: [
    "~/Library/Application Support/Botto",
    "~/Library/Caches/com.sree.botto.mac",
    "~/Library/Preferences/com.sree.botto.mac.plist",
  ]
end
