cask "corewidgets" do
  version "3.0.7"
  sha256 "21c8b34731a66375cd72c95157feaa6a494a8846858064642888d792140f2678"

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
