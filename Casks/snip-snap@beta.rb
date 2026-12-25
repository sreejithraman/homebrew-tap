cask "snip-snap@beta" do
  version "0.7.0-beta.397"
  sha256 "1f92134a9d08bf04dc919f10a019f1342cb2b4f7e814fe8b9a5aa3d5f0088602"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.397/Snip-Snap-0.7.0.zip"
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
