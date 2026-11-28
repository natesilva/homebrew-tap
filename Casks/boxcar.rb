cask "boxcar" do
  version "1.7"
  sha256 "0609c3372854830723602d5418b6f9c3395527535f71c30f7bf133800df778d8"

  url "https://github.com/natesilva/boxcar/releases/download/v#{version}/Boxcar-#{version}.zip"
  name "Boxcar"
  desc "Menu bar app for managing Docker containers"
  homepage "https://github.com/natesilva/boxcar"

  livecheck do
    url "https://natesilva.github.io/boxcar/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Boxcar.app"

  zap trash: "~/Library/Preferences/com.natesilva.Boxcar.plist"
end
