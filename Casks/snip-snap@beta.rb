cask "snip-snap@beta" do
  version "0.6.1-beta.308"
  sha256 "625a2683b52634f37f767d063c6e1f0eb1907fd2997d25473b31d89187533970"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.308/Snip-Snap-0.6.1.zip"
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
