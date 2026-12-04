cask "netcatty" do
  arch arm: "arm64", intel: "x64"

  version "1.2.2"
  sha256 arm:   "4d443e6bd69f476b57997aee11c3fc0d40f3364ade86a10f3b78fb15bb1a5ab1",
         intel: "c4106751efd0f7dc37529b14c2389c3ae3af29a800b39240c66bec017116bc27"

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
