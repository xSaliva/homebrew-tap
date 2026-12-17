cask "corewidgets" do
  version "3.0.4"
  sha256 "264bbaf14805366db06d4bf916c6e85b419eb74d0987bedfc20f45f2c3051c7e"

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
