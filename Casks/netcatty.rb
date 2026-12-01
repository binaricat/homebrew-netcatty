cask "netcatty" do
  arch arm: "arm64", intel: "x64"

  version "1.1.97"
  sha256 arm:   "9e9d13398cb8988cc0371d7d85d2e4b1b59b0f39480c27a1c372f22829f0b4d8",
         intel: "0b9635533af65d55c76003d98c094c55022ad22e8f1f3d80c0dc4058339c6325"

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
