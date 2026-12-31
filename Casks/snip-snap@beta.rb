cask "snip-snap@beta" do
  version "0.7.0-beta.477"
  sha256 "e86514bdd3f9d7b01430f377d89fca9542469bdf08a31e1f757573f6af965b08"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.477/Snip-Snap-0.7.0.zip"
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
