cask "snip-snap@beta" do
  version "0.7.0-beta.478"
  sha256 "8a79e43dc14e123bc1127a09d044f4dada3a1e69d7f3ff9923acb40d5e2771e4"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.478/Snip-Snap-0.7.0.zip"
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
