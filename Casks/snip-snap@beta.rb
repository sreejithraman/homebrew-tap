cask "snip-snap@beta" do
  version "0.6.1-beta.316"
  sha256 "6f69121d73da911d5b70eb8451bdae6f76f3fbb2083bea634cd49d8aa97a915a"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.6.1-beta.316/Snip-Snap-0.6.1.zip"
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
