cask "snip-snap@beta" do
  version "0.6.1-beta.320"
  sha256 "3adfb0954a9baffd40129062038b38b97b10d388bd456cf6bcfea28f5b7c5c69"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.320/Snip-Snap-0.6.1.zip"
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
