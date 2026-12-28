cask "snip-snap@beta" do
  version "0.7.0-beta.427"
  sha256 "64793f5150ba5469586bd8d3a361b2637d26456497aee12fbff9337730fafc97"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.427/Snip-Snap-0.7.0.zip"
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
