cask "snip-snap@beta" do
  version "0.7.0-beta.480"
  sha256 "1e1e216b732adf17387ee40cd40d71adeca36684543f4e9fc1c1a17ea059d819"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.480/Snip-Snap-0.7.0.zip"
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
