cask "shade" do
  version "1.1.0"
  sha256 "f5a14c8fff82faab668e1cd9cb30e62a7a256cd47c6a584bc307ad5176b279bf"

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
