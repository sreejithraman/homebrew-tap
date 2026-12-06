cask "snip-snap@beta" do
  version "0.6.1-beta.307"
  sha256 "04026f16bb105bc26fe7eb8ba215617f2c81d018a8db0549fa97ae34e2f72106"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.307/Snip-Snap-0.6.1.zip"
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
