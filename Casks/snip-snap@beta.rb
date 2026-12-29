cask "snip-snap@beta" do
  version "0.7.0-beta.461"
  sha256 "8e98da86ce4785773fb516f1c54869ef5c553ff84467520df09ff4ce1ec1b4e1"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.461/Snip-Snap-0.7.0.zip"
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
