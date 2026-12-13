cask "nag" do
  version "1.0.2"
  sha256 "2f944290237c866c6aeac7a980976332a9762401a8b59b4fedea5a375a23c610"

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
