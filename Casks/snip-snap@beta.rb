cask "snip-snap@beta" do
  version "0.7.0-beta.482"
  sha256 "2f27c59e7fe35ab4269651ab5f6a33ee1777a4c50fc3e556f65e2734fa86364e"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.482/Snip-Snap-0.7.0.zip"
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
