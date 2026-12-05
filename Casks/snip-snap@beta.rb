cask "snip-snap@beta" do
  version "0.6.1-beta.306"
  sha256 "d780debc8066b4f50d65038b839f90b2e0d576a534bedfb6ce62638727e43d78"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.306/Snip-Snap-0.6.1.zip"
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
