cask "daqifi" do
  arch arm: "arm64", intel: "x64"

  version "4.3.0"
  sha256 arm:   "78b6b288a2dc14a1715bb141dad23439bf12b146108396e570411446595ac6a6",
         intel: "713d93b3047790ee98c821c7498a781e1c5259af88619a1fafabd779b1c161c4"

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
