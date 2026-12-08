cask "snip-snap@beta" do
  version "0.6.1-beta.319"
  sha256 "0ac90dc834e42285fca23339da3e6828ead86e1320a5e1f398bb10f7d31c2ed9"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.319/Snip-Snap-0.6.1.zip"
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
