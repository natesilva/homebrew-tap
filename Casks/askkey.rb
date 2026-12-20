cask "askkey" do
  version "0.4.0"
  sha256 "8c095cee37b19b0aa14b855be9c1fcb0134d15e847d44e8d085c047b561b1dbc"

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
