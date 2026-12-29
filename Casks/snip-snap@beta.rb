cask "snip-snap@beta" do
  version "0.7.0-beta.463"
  sha256 "7e9831de80204a0372cf136fa2ccee88abe84300e2ff4f58afc31d02fd25beae"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.463/Snip-Snap-0.7.0.zip"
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
