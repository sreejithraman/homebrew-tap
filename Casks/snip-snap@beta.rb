cask "snip-snap@beta" do
  version "0.6.1-beta.325"
  sha256 "c9ff6a01c661d96c577793336676f9a76dddcdb87a9b040cf048790747c5396f"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.325/Snip-Snap-0.6.1.zip"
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
