cask "snip-snap@beta" do
  version "0.6.1-beta.372"
  sha256 "c9997ffdbeec43b0cc1335e9a6e48389f41ff809ee4daa37368bcd7791235ace"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.372/Snip-Snap-0.6.1.zip"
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
