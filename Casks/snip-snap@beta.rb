cask "snip-snap@beta" do
  version "0.6.1-beta.371"
  sha256 "8890cef4c813649d2f0fe7af0884e94ee23cfea06017d29b1503d76d7104b8c1"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.371/Snip-Snap-0.6.1.zip"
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
