cask "snip-snap@beta" do
  version "0.6.1-beta.367"
  sha256 "f74e7b02554ce38c00b215b6f5d381a65c0cff2234b8aa35a8b0d1b47ef150c2"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.367/Snip-Snap-0.6.1.zip"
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
