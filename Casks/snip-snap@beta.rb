cask "snip-snap@beta" do
  version "0.6.1-beta.344"
  sha256 "783aeb4bab73f849a8d83b4acb575044a7d15db0b5cb33fb43c06a94eb4ad505"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.344/Snip-Snap-0.6.1.zip"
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
