cask "timber" do
  version "1.0.9"
  sha256 "253f203fc751cbe3393aa6c6620d08571cf4632ec7e9c544ba98d5f2c0c21889"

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
