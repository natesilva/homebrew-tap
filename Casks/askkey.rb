cask "askkey" do
  version "0.5.0"
  sha256 "76da104cd6b53ca2830bbba819fca4bc4197a08a5c4a84c3552c5e490799b028"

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
