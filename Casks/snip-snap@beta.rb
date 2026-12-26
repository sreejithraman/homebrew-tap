cask "snip-snap@beta" do
  version "0.7.0-beta.400"
  sha256 "57ca372c9ef878d34634c8b923b740fb54cb77e097cde7650458b01c3df9bb28"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.400/Snip-Snap-0.7.0.zip"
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
