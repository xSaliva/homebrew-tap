cask "corewidgets" do
  version "3.0.5"
  sha256 "29679574e9d59c8876a30deb8785da9c5c406ecda69790e7eacd20ba465d103b"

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
