cask "daqifi" do
  arch arm: "arm64", intel: "x64"

  version "4.1.1"
  sha256 arm:   "3eda7d64a9c4e0810da3ebf8366f1421ec2dae5823b5d6917f143eaa81990527",
         intel: "1f26cbe4e1f82f4b37a3f5c2d11a43a57d693b0e97dd1adb0568e16ee5f92ce5"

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
