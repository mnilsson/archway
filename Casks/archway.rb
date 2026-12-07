cask "archway" do
  version "0.3.0"
  sha256 "ac94330bcb03afb8b87c20ccdf3274a40dd341e3d24c5ebb511e934c86fcf5bb"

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
