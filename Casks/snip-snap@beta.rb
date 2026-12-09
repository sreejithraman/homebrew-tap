cask "snip-snap@beta" do
  version "0.6.1-beta.348"
  sha256 "f64cd604b0d2c45ec9bad1887ff0be9ba26d3b48d4c2d40a51c59009fefc230c"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.348/Snip-Snap-0.6.1.zip"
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
