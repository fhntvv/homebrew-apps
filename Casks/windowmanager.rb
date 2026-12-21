cask "windowmanager" do
  version "0.4.3"
  sha256 "934498de5e51da5349d8a1cf8c02d8b5e43ecb9f95ccaafc1cb93ba97f7e8de2"

  url "https://github.com/fhntvv/window-manager/releases/download/v#{version}/WindowManager-#{version}.dmg"
  name "WindowManager"
  desc "Keyboard-driven window manager for macOS"
  homepage "https://github.com/fhntvv/window-manager"

  depends_on macos: ">= :ventura"

  app "WindowManager.app"

  uninstall quit: "com.windowmanager"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/WindowManager.app"]
    system_command "/usr/bin/open",
                   args: ["#{appdir}/WindowManager.app"]
  end

  zap trash: [
    "~/Library/LaunchAgents/com.windowmanager.plist",
    "~/.config/windowmanager",
  ]
end
