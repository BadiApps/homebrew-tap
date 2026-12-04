cask "badiapps" do
  version "1.1"
  sha256 "f6aa74ef4529f8789563fcc86350f0b0d0fac0e285e95f3bed87d03bb03cedf5"

  url "https://badiapps.com/BadiApps-#{version}.dmg"
  name "BadiApps"
  desc "Finder cut and paste, folder preview, window tiling and pointer locator"
  homepage "https://badiapps.com/"

  livecheck do
    url "https://badiapps.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "BadiApps.app"

  uninstall quit: "com.macapps.MacApps"

  zap trash: [
    "~/Library/Application Support/BadiApps",
    "~/Library/Caches/com.macapps.MacApps",
    "~/Library/HTTPStorages/com.macapps.MacApps",
    "~/Library/Preferences/com.macapps.MacApps.plist",
  ]
end
