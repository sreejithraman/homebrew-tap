cask "snip-snap@beta" do
  version "0.6.1-beta.369"
  sha256 "9c0fcb2920dddf794074fc5f13f1bac48ef8f5a863f8a3c24c13bd41b9698369"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.369/Snip-Snap-0.6.1.zip"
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
