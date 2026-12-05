cask "badiapps" do
  version "1.2.1"
  sha256 "5dbc819cc2c22466a454a393bbeef3ccae0d84cf6af26565264754a5b65787d6"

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
