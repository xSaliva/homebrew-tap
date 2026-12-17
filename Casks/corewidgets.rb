cask "corewidgets" do
  version "3.0.3"
  sha256 "9c6c46be215f1f11ceac47c636bd2c7622cff526cf7d0971db6fb1b148df2b05"

  url "https://ckesid.gr/assets/palmos/corewidgets/CoreWidgets-#{version}.dmg"
  name "CoreWidgets"
  desc "Music in the notch, a Launcher, widgets and a desk pet"
  homepage "https://ckesid.gr/corewidgets/"

  livecheck do
    url "https://ckesid.gr/corewidgets/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "CoreWidgets.app"

  zap trash: [
    "~/Library/Containers/gr.ckesidis.core",
    "~/Library/Containers/gr.ckesidis.core.live-music",
    "~/Library/Containers/gr.ckesidis.core.widgets",
  ]
end
