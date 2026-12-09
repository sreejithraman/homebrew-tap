cask "snip-snap@beta" do
  version "0.6.1-beta.343"
  sha256 "d4a0d3917a429f1b169f734f587201ce539e541780ca896421b7ca8ec9ef8bea"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.343/Snip-Snap-0.6.1.zip"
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
