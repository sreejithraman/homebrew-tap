cask "snip-snap@beta" do
  version "0.6.1-beta.341"
  sha256 "56aa22f9330a74a4804ccd5d714db41f6018da2107b4988af5534274669ce64d"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.341/Snip-Snap-0.6.1.zip"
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
