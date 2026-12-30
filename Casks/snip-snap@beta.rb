cask "snip-snap@beta" do
  version "0.7.0-beta.473"
  sha256 "29ab1196a422f34571fb26d1dde25cbf41b0d18a93918ba508ea2aa1b6877b64"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.473/Snip-Snap-0.7.0.zip"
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
