cask "snip-snap@beta" do
  version "0.6.1-beta.340"
  sha256 "ff5e53cfcd0170053a3f087d5e4689e88ba379db5dc4168bab8b0fbc41f6aa17"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.340/Snip-Snap-0.6.1.zip"
  name "Snip Snap Beta"
  desc "Keep saved snips ready to use later"
  homepage "https://sree.world/snip-snap"

  auto_updates true
  conflicts_with cask: "snip-snap"
  depends_on macos: :tahoe

  app "Snip Snap.app"
  binary "#{appdir}/Snip Snap.app/Contents/MacOS/snipsnap"

  zap trash: [
    "~/Library/Caches/world.sree.snipsnap",
    "~/Library/Preferences/world.sree.snipsnap.plist",
  ]
end
