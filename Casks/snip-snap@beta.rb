cask "snip-snap@beta" do
  version "0.7.0-beta.386"
  sha256 "df541936cf693d3fb733c01c512333f9be26d118cdce3604d34207d57277580c"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.386/Snip-Snap-0.7.0.zip"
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
