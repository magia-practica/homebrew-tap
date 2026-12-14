cask "timber" do
  version "1.0.8"
  sha256 "c0497f42c51735f413e03ac9bba4911e79f564ee3e999072bc994103c587606a"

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
