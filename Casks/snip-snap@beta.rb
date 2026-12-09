cask "snip-snap@beta" do
  version "0.6.1-beta.346"
  sha256 "fdf31d1f07994c60dd4545d9fd7fb156b31fa016b78b357ac93c882b6376ba2c"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.346/Snip-Snap-0.6.1.zip"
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
