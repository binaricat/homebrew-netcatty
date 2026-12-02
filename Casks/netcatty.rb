cask "netcatty" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "125bcfc3a4df610163df2e15b69e39cc9d2cb62c99bcd33cba361d14edbed015",
         intel: "3981e26f4ee6ce3542e8fe8cc6de18cac66d278f51d3100ff0e85ce1fb1def6a"

  url "https://github.com/binaricat/Netcatty/releases/download/v#{version}/Netcatty-#{version}-mac-#{arch}.dmg"
  name "Netcatty"
  desc "Modern SSH manager and terminal app"
  homepage "https://github.com/binaricat/Netcatty"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Netcatty.app"

  zap trash: [
    "~/Library/Application Support/Netcatty",
    "~/Library/Caches/com.netcatty.app",
    "~/Library/Caches/com.netcatty.app.ShipIt",
    "~/Library/Logs/Netcatty",
    "~/Library/Preferences/com.netcatty.app.plist",
    "~/Library/Saved Application State/com.netcatty.app.savedState",
  ]
end
