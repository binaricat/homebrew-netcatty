cask "netcatty" do
  arch arm: "arm64", intel: "x64"

  version "1.1.98"
  sha256 arm:   "29891a1d7435835e6d38f4e5da2cd846c430124975342dd9d117a8b6a566dbc4",
         intel: "90d9876c55de8b322e988ea8f79667a7b2168d0c1810075bb13006440fbcd95b"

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
