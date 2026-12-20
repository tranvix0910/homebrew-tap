cask "vixist" do
  version "0.3.0"
  sha256 "e3a724e2e8f56b23ae00589e63de0a64c45029e25d0a39df2cc7d0edd8a2941b"

  url "https://github.com/tranvix0910/vixist/releases/download/v0.3.0/Vixist_#{version}_universal.dmg"
  name "Vixist"
  desc "Inspect and clean packages, caches and build artifacts"
  homepage "https://github.com/tranvix0910/vixist"

  # The app updates itself through the Tauri updater.
  auto_updates true
  depends_on :macos

  app "Vixist.app"

  zap trash: [
    "~/Library/Application Support/dev.vixist.app",
    "~/Library/Application Support/vixist",
    "~/Library/Caches/dev.vixist.app",
    "~/Library/Preferences/dev.vixist.app.plist",
    "~/Library/Saved Application State/dev.vixist.app.savedState",
    "~/Library/WebKit/dev.vixist.app",
  ]

  caveats <<~CAVEATS
    Vixist is not notarized by Apple. On first launch macOS will block it:
    open System Settings > Privacy & Security and click "Open Anyway".
  CAVEATS
end
