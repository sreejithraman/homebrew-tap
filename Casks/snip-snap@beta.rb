cask "snip-snap@beta" do
  version "0.7.0-beta.481"
  sha256 "a853c4ff06d2ab27c67f3648fe7cfe7aad194f15b1ee17ce483e924f5799bd5a"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.481/Snip-Snap-0.7.0.zip"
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
