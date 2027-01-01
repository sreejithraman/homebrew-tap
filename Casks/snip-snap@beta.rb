cask "snip-snap@beta" do
  version "0.7.0-beta.483"
  sha256 "c5322220a9cf456d24fd07ec57df29670c783a9dfacb72c37a43c98a79c3c0e5"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.483/Snip-Snap-0.7.0.zip"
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
