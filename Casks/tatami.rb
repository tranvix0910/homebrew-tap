cask "tatami" do
  version "0.7.0"
  sha256 "d717b57b1d3cfa97ec5e63bed21bba464235fe23c5515e5e7e8957a85041ff4d"

  url "https://github.com/tranvix0910/tatami/releases/download/v#{version}/Tatami-#{version}.dmg"
  name "Tatami"
  desc "Keyboard-driven launcher and window manager"
  homepage "https://github.com/tranvix0910/tatami"

  depends_on :macos

  app "Tatami.app"

  uninstall quit: "com.tatami.app"

  zap launchctl: "com.tatami.app",
      trash:     [
        "~/Library/Application Support/tatami",
        "~/Library/LaunchAgents/com.tatami.app.plist",
      ]

  caveats <<~CAVEATS
    Tatami is not notarized by Apple. On first launch macOS will block it:
    open System Settings > Privacy & Security and click "Open Anyway".

    Tatami needs the Accessibility permission to move windows. macOS may ask
    for it again after an update.
  CAVEATS
end
