cask "daqifi" do
  arch arm: "arm64", intel: "x64"

  version "4.0.2"
  sha256 arm:   "e63d9e06615106689001ae5567bdc6ee9c68055522c9d169163f3456ba70abf1",
         intel: "97af4608d7ed02bafb2e061c8512beeeff9da02a3d222000ae3f9024380ae1e1"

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
