cask "archway" do
  version "0.3.1"
  sha256 "fc9996fdd7d584b5b76d75cb8339a536ddf68eb0aff63b582164a7949d0dd73a"

  url "https://github.com/mnilsson/archway/releases/download/v#{version}/Archway-#{version}-universal.dmg"
  name "Archway"
  desc "Menu bar app for wg-quick tunnels"
  homepage "https://github.com/mnilsson/archway"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: ["wireguard-tools", "wireguard-go"]
  depends_on macos: :ventura

  app "Archway.app"

  zap trash: [
    "~/Library/Application Support/Archway",
    "~/Library/Preferences/se.mnilsson.archway.plist",
  ]
end
