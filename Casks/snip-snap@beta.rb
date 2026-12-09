cask "snip-snap@beta" do
  version "0.6.1-beta.342"
  sha256 "b5e6961aadc538eba498d4d664883024900f4b9d4241ab6fcfd26fe58c3143dc"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.342/Snip-Snap-0.6.1.zip"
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
