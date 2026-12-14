cask "timber" do
  version "1.0.10"
  sha256 "ae7357d27fad457937392acd6d15a1daf29f265753dc49b91e162652a6225d3c"

  url "https://github.com/magia-practica/timber/releases/download/v#{version}/Timber-#{version}.dmg"
  name "Timber"
  desc "Menu bar countdown timer that tints the menu bar as time runs out"
  homepage "https://magia-practica.github.io/timber/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Timber.app"

  uninstall quit: "com.ignotietquasiocculti.timber"

  zap trash: [
    "~/Library/Caches/com.ignotietquasiocculti.timber",
    "~/Library/HTTPStorages/com.ignotietquasiocculti.timber",
    "~/Library/Preferences/com.ignotietquasiocculti.timber.plist",
  ]
end
