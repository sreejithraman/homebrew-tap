cask "snip-snap@beta" do
  version "0.6.1-beta.364"
  sha256 "c2d990482f624d965e8301b5428335d4c2c297a18b2fe10afc17c7eedc45a7e0"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.364/Snip-Snap-0.6.1.zip"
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
