cask "snip-snap@beta" do
  version "0.7.0-beta.479"
  sha256 "ca083421bd99feefbcc233f6bb81b2b4f4a90c0573e5cc102b02b6a06a95602d"

  url "https://github.com/sreejithraman/snip-snap/releases/download/v0.7.0-beta.479/Snip-Snap-0.7.0.zip"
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
