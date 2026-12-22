cask "vixist" do
  version "0.4.1"
  sha256 "9103430a905173fb9a01b2726c969f95322a89b465a32613b03b37aca32945a3"

  url "https://github.com/tranvix0910/vixist/releases/download/v0.4.1/Vixist_#{version}_universal.dmg"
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
