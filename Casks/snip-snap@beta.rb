cask "snip-snap@beta" do
  version "0.6.1-beta.309"
  sha256 "4b8e4eca9f27b2488f2922c6cee9f770b9d548e1563e71458a8bf064df69f68a"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.309/Snip-Snap-0.6.1.zip"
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
