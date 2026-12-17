cask "snip-snap@beta" do
  version "0.7.0-beta.388"
  sha256 "6eea619a0b3c35d24a52530ca183db183a23e6db44552b6dbfdaa0f61cfa55ef"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.388/Snip-Snap-0.7.0.zip"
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
