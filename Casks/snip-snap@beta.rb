cask "snip-snap@beta" do
  version "0.7.0-beta.404"
  sha256 "f2506e39f120b2fb2bcd65c285fa92451ac6cbe4af009a7b45ac2008f14ddda3"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.404/Snip-Snap-0.7.0.zip"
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
