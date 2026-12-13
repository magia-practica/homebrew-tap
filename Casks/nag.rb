cask "nag" do
  version "1.0.1"
  sha256 "1d1d8bb65097bad7995fcd52e7021e6ae07d261f898391c5133a47a895ddcda6"

  url "https://github.com/magia-practica/nag/releases/download/v#{version}/Nag-#{version}.dmg"
  name "Nag"
  desc "Post native notifications that stay on screen"
  homepage "https://magia-practica.github.io/nag/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Nag.app"

  uninstall quit: "com.codefriar.nagapp"

  zap trash: [
    "~/Library/Caches/com.codefriar.nagapp",
    "~/Library/HTTPStorages/com.codefriar.nagapp",
    "~/Library/Preferences/com.codefriar.nagapp.plist",
  ]
end
