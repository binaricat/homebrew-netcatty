cask "netcatty" do
  arch arm: "arm64", intel: "x64"

  version "1.1.95"
  sha256 arm:   "26e622b108b09b291c8b52f377db5fa4c0ac3b5d9e1fe55e9f40cfa12158fd76",
         intel: "43beacc71922e2142b8dd61cc77a9cc837c7ff12e519ce95a4f751a7f46b7bb2"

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
