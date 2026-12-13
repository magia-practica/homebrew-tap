cask "shade" do
  version "0.0.3"
  sha256 "a2d1e39675a7d86db1d6d7fb01547b71f4735d66d911cad05f567f9300535c61"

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
