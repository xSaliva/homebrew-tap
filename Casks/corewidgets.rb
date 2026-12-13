cask "corewidgets" do
  version "3.0.2"
  sha256 "52ea74bf5ba0582ddcb974c32846b57803dde31d8e053fe366183932499dc982"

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
