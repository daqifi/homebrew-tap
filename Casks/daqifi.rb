cask "daqifi" do
  arch arm: "arm64", intel: "x64"

  version "4.2.0"
  sha256 arm:   "e9a2a8244d983faba672f1662f470d58d0802652cdc357fe68b6845a98e90efb",
         intel: "d4025760e197d4de70a5d829e9c30e59da31f31864f029c9b20995ce0937066d"

  url "https://github.com/daqifi/daqifi-app/releases/download/v#{version}/DAQiFi-#{version}-osx-#{arch}.zip"
  name "DAQiFi"
  desc "Stream, plot and record data from DAQiFi Nyquist data-acquisition devices"
  homepage "https://www.daqifi.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "DAQiFi.app"

  zap trash: [
    "~/Library/Application Support/DAQiFi",
    "~/Library/Caches/velopack/Daqifi.App",
    "~/Library/Logs/velopack_Daqifi.App.log",
    "~/Library/Preferences/com.daqifi.app.plist",
    "~/Library/Saved Application State/com.daqifi.app.savedState",
  ]
end
