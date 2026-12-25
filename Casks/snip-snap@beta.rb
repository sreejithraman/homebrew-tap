cask "snip-snap@beta" do
  version "0.7.0-beta.396"
  sha256 "aec16f0bd005b40f30f884dcc3f44e07392dbfe10ef1bd6393935c1b2ec3cd24"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.396/Snip-Snap-0.7.0.zip"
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
