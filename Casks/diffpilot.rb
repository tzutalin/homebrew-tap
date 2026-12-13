cask "diffpilot" do
  version "0.1.8"
  sha256 "985d7071dc978876b257584d06ddf6869b5f01469933d7da52e2dcfbffc22ed9"

  url "https://github.com/tzutalin/DiffPilot/releases/download/v#{version}/DiffPilot-#{version}-universal.dmg"
  name "DiffPilot"
  desc "Native app for reviewing Git changes and pull requests with coding agents"
  homepage "https://tzutalin.github.io/DiffPilot/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "DiffPilot.app"
  binary "#{appdir}/DiffPilot.app/Contents/MacOS/dip"

  zap trash: [
    "~/Library/Application Support/dip",
    "~/Library/Caches/dip",
    "~/Library/Preferences/com.diffpilot.dip.plist",
    "~/Library/Saved Application State/com.diffpilot.dip.savedState",
  ]
end
