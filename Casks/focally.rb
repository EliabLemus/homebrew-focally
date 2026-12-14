cask "focally" do
  version "0.15.0"
  sha256 "66477650ffe99831ceb42f07d63e90993c386259f77aac66c27003a824f73a35"

  url "https://github.com/EliabLemus/focally/releases/download/v#{version}/Focally-v#{version}.dmg"
  name "Focally"
  desc "Minimal menu bar focus timer with automatic DND and Slack status"
  homepage "https://github.com/EliabLemus/focally"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Focally.app"

  zap trash: [
    "~/Library/Application Support/Focally",
    "~/Library/Preferences/app.focally.mac.plist",
  ]
end
