cask "snip-snap@beta" do
  version "0.7.0-beta.434"
  sha256 "2f3717c2b1448d22007ffabc7c1d17004fb7a82b4cdff95497cb1b2ab2728097"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.434/Snip-Snap-0.7.0.zip"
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
