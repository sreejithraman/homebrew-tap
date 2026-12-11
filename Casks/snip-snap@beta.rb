cask "snip-snap@beta" do
  version "0.6.1-beta.376"
  sha256 "3442d662a6c151bd223975526e22c153c4be00acf95e5554efcff041e76d926f"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.376/Snip-Snap-0.6.1.zip"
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
