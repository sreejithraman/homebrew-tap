cask "snip-snap@beta" do
  version "0.7.0-beta.392"
  sha256 "8b4103e0460277433d580d483704061bb0dbc76a2f1719dc5a0445319e3115b0"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.392/Snip-Snap-0.7.0.zip"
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
