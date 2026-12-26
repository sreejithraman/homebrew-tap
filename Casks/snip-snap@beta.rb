cask "snip-snap@beta" do
  version "0.7.0-beta.402"
  sha256 "11bf92650d4ba02d7209ac5aaafc8fda9a18bd2ff5ac37104d45877f6bf476ec"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.402/Snip-Snap-0.7.0.zip"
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
