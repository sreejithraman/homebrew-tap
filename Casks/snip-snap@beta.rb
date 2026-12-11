cask "snip-snap@beta" do
  version "0.6.1-beta.375"
  sha256 "adf229533a6ed769a5132eb3a2c86437fea734811560dd2c68ac9c00c18cbf06"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.375/Snip-Snap-0.6.1.zip"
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
