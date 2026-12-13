cask "shade" do
  version "1.0.0"
  sha256 "ca629f047d1bbe199cc33af3981a59a483a6145eec58a292cc9b83ba8252cb56"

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
