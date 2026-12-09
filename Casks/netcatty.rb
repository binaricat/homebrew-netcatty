cask "netcatty" do
  arch arm: "arm64", intel: "x64"

  version "1.2.3"
  sha256 arm:   "8324b7ea0d7237d405845f217fad967d0c8d9cebc35af7a58db45cc9a1ac23af",
         intel: "527b1c6d894db963f7bd36f49abbd3a49673fa7885ae8d09af5d0da86443e6e4"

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
