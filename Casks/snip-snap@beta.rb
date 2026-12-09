cask "snip-snap@beta" do
  version "0.6.1-beta.334"
  sha256 "1c00be2b8a41deb2ab9bb35a7839dad98037ac2d3c15635c057bf7f8f0db6bba"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.334/Snip-Snap-0.6.1.zip"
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
