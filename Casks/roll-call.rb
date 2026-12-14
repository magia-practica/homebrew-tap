cask "roll-call" do
  version "1.0.2"
  sha256 "5a204b48d672b2ae3b7fa46010a2693265c531e61cb2ac5ce5f96c02fff9ee4e"

  url "https://github.com/magia-practica/rollcall/releases/download/v#{version}/Roll-Call-macOS.dmg"
  name "Roll Call"
  desc "See, name and wake the devices on your network"
  homepage "https://magia-practica.github.io/rollcall/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Roll Call.app"

  zap trash: "~/Library/Application Support/Roll Call"
end
