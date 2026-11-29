cask "netcatty" do
  arch arm: "arm64", intel: "x64"

  version "1.1.96"
  sha256 arm:   "343daccc2fb7547fb4dd928da9f17c43c4230fdc3c1d7bd70e16717e3a9db9d1",
         intel: "ea1ba1e987f71765063cec00c48fdc7d4aa7772e96b0a693c21eab9601237642"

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
