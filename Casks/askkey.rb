cask "askkey" do
  version "0.5.1"
  sha256 "2d445ac49ffc624fb19d557bdf6e620d221c99c1f5b3021fcbe3e8db054ec407"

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
