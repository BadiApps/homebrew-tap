cask "badiapps" do
  version "1.2"
  sha256 "3550c33008da25b9afdf0aa7dff02499148bd283529b28313d74be83d631a9b5"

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
