cask "askkey" do
  version "0.5.2"
  sha256 "ed0be42dcae57e55dd7bef5b8b1aaf3e477bb151ac77c61192d338fd50957b81"

  url "https://github.com/natesilva/askkey/releases/download/v#{version}/askkey-#{version}.zip"
  name "askkey"
  desc "Store keychain secrets that require approval before use"
  homepage "https://github.com/natesilva/askkey"

  livecheck do
    url "https://natesilva.github.io/askkey/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "askkey.app"
  binary "askkey.app/Contents/MacOS/askkey"
  binary "askkey.app/Contents/MacOS/askkey", target: "ak"

  zap trash: "~/Library/Preferences/com.natesilva.askkey.plist"
end
