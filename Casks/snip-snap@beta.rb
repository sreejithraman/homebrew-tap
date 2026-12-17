cask "snip-snap@beta" do
  version "0.7.0-beta.385"
  sha256 "dab11f4f78f7ce167d21014e2b16f618e3fa609206d4249ac616fbb64fe4f7f7"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.385/Snip-Snap-0.7.0.zip"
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
