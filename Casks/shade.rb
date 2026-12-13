cask "shade" do
  version "0.0.2"
  sha256 "f6d9fd7b412aefde6f0f477314c97f3fc7c2fcc633ff70a70b6d222028df4623"

  url "https://github.com/magia-practica/shade/releases/download/v#{version}/Shade-#{version}.dmg"
  name "Shade"
  desc "Roll windows up into their title bars"
  homepage "https://magia-practica.github.io/shade/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "Shade.app"

  uninstall quit:      "com.magia-practica.shade",
            launchctl: "com.magia-practica.shade.agent"

  zap trash: [
    "~/Library/Application Support/com.magia-practica.shade",
    "~/Library/Caches/com.magia-practica.shade",
    "~/Library/HTTPStorages/com.magia-practica.shade",
    "~/Library/Preferences/com.magia-practica.shade.plist",
  ]
end
