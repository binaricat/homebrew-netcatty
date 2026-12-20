cask "netcatty" do
  arch arm: "arm64", intel: "x64"

  version "1.2.4"
  sha256 arm:   "fb5545549a686650cd43771d0015c1ed5bf5b04861a02823effae00378df6949",
         intel: "ada7daec57f8f3fc5fbea11d24579b8ad31e2f6f69a3ab30c732f9237d749c74"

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
