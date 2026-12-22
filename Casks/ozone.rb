cask "ozone" do
  version "1.0.0"
  sha256 "d2507b661c84b182b8880869c9e536df7a30d01ed3995f2ef67e7ef37716eb0e"

  url "https://github.com/bhargavram-sec/ozone-mac/releases/download/v#{version}/Ozone-#{version}.dmg"
  name "Ozone"
  desc "Ultra-lightweight native trackpad edge sliders & corner shortcuts"
  homepage "https://bhargavram-sec.github.io/ozone-mac/"

  depends_on macos: ">= :sonoma"

  app "Ozone.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Ozone.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Preferences/app.ozone.macos.plist",
  ]
end
