cask "netcatty@2" do
  arch arm: "arm64", intel: "x64"

  version "2.0.0"
  sha256 arm:   "8ae70c9efad086cf04a9d106b0cefa0a791d4fac22a5a7c4a582450d5aee9fda",
         intel: "4d4199ad8305b2857af2ae3c0c7a372da088611b41add7f40343e6a43c44c25e"

  url "https://github.com/binaricat/Netcatty/releases/download/v#{version}/Netcatty-#{version}-mac-#{arch}.dmg"
  name "Netcatty"
  desc "Modern SSH manager and terminal app"
  homepage "https://github.com/binaricat/Netcatty"

  livecheck do
    skip "Existing profiles require the supervised in-app updater"
  end

  conflicts_with cask: "netcatty"

  auto_updates true
  depends_on macos: :monterey

  # The declarative command runner is available in Homebrew 7; older Brew
  # versions cannot enforce this guard. Refuse at cask load, before replacing anything.
  if HOMEBREW_VERSION.to_s.split(".").first.to_i < 7 || !respond_to?(:preflight_steps)
    raise "Netcatty requires Homebrew 7 or newer for its safe upgrade guard. Run brew update or use the official in-app updater."
  end

  # Homebrew backs up the previous app before preflight on upgrade. Inspect
  # both the configured app directory and any prior Caskroom generation.
  # Only a new install or the exact already-migrated signed app is safe.
  preflight_steps do
    run "/bin/bash", args: ["-eu", "-c", <<~'SH', "--", "{{staged_path}}", "{{caskroom_path}}", "{{appdir}}"]
      set -o pipefail
      stage="$1"
      room="$2"
      appdir="$3"
      fail() {
        echo "${1:-Unsafe install}: Netcatty cannot safely replace your existing installation. Open the previous signed app and use Check for Updates first. Keep both profile folders and all recovery files." >&2
        exit 1
      }
      cdhash() {
        /usr/bin/codesign -d --verbose=4 "$1" 2>&1 | /usr/bin/awk -F= '$1=="CDHash" {print $2}'
      }
      valid_native() {
        local bundle="$1" marker hash
        [[ -d "$bundle" && ! -L "$bundle" ]] || return 1
        marker=$(/usr/libexec/PlistBuddy -c 'Print :NetcattyNativeRuntime' "$bundle/Contents/Info.plist" 2>/dev/null) || return 1
        [[ "$marker" == gpui ]] || return 1
        hash=$(cdhash "$bundle") || return 1
        [[ "$hash" == "$expected" ]] || return 1
        /usr/bin/codesign --verify --deep --strict "$bundle" 2>/dev/null
      }
      expected=$(cdhash "$stage/Netcatty.app") || fail "Cannot identify staged signed app"
      [[ "$expected" =~ ^[[:xdigit:]]{40}$ ]] || fail "Invalid staged signature identity"
      [[ -d "$room" && -r "$room" && -x "$room" && -d "$appdir" && -r "$appdir" && -x "$appdir" ]] || fail "Cannot inspect installation directories"
      shopt -s nullglob
      for generation in "$room"/*; do
        [[ "$generation" == "$stage" ]] && continue
        valid_native "$generation/Netcatty.app" || fail "Previous Homebrew app does not match this signed build"
      done
      target="$appdir/Netcatty.app"
      [[ ! -L "$target" ]] || fail
      if [[ -e "$target" ]]; then
        # Brew can leave an empty app directory while backing up the old app.
        shopt -s dotglob
        contents=("$target"/*)
        if [[ ! -d "$target" || ${#contents[@]} -ne 0 ]]; then
          valid_native "$target" || fail "Existing app does not match this signed build"
        fi
      fi
    SH
  end

  app "Netcatty.app"

  caveats <<~EOS
    Existing Netcatty users must migrate using Check for Updates in their previous signed app.
    Do not uninstall/reinstall the legacy cask to perform migration.
    This separate cask is for fresh installations. The legacy cask is intentionally preserved and cannot be installed at the same time.
    This cask is pinned to the exact signed version until a safe package-manager update path is available.
    If you have an existing data folder but no app, reinstall the exact previous signed app first; never delete the profiles to bypass migration.
  EOS
end
