cask "badiapps" do
  version "1.3"
  sha256 "bbf74fe61aadadecb3f48de8248e123c4aebdf64ef49edabb3f7115e2546e507"

  url "https://badiapps.com/BadiApps-#{version}.dmg"
  name "BadiApps"
  desc "Finder cut and paste, folder preview, window tiling and pointer locator"
  homepage "https://badiapps.com/"

  livecheck do
    url "https://badiapps.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "BadiApps.app"

  uninstall quit: "com.macapps.MacApps"

  zap trash: [
    "~/Library/Application Support/BadiApps",
    "~/Library/Caches/com.macapps.MacApps",
    "~/Library/HTTPStorages/com.macapps.MacApps",
    "~/Library/Preferences/com.macapps.MacApps.plist",
  ]
end
