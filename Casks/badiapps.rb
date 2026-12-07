cask "badiapps" do
  version "1.3.1"
  sha256 "592ba8b85c315c63c5a962120ccb58b0ad8305826e1faa8477c7d097fdd6a17f"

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
