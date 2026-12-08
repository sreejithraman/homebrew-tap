cask "snip-snap@beta" do
  version "0.6.1-beta.321"
  sha256 "4159b0884e60767a8e97b7823c122a4648f1a77874a1ff921961f014530f422e"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.321/Snip-Snap-0.6.1.zip"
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
