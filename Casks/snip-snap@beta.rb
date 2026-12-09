cask "snip-snap@beta" do
  version "0.6.1-beta.366"
  sha256 "71f5b04b35e61404fa4e11c04dc48506f6c15dc896f66f5c6c9c99fc9ac9406a"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.366/Snip-Snap-0.6.1.zip"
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
