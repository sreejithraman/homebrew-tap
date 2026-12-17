cask "snip-snap@beta" do
  version "0.7.0-beta.387"
  sha256 "56691fc8e78ac28b68c853e15c854f893cdf1eca45c281d0a738da2068dabadc"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.387/Snip-Snap-0.7.0.zip"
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
