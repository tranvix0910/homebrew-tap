cask "ferry" do
  version "0.3.1"
  sha256 "5cec984aa20518d2e3a1f11dbd7a1e485c04ba92d019e77b55c68db520c67f99"

  url "https://github.com/tranvix0910/ferry/releases/download/v#{version}/Ferry-#{version}.dmg"
  name "Ferry"
  desc "Menu bar launcher for SSH, SSM sessions and port-forward tunnels"
  homepage "https://github.com/tranvix0910/ferry"

  # The app updates itself through Sparkle.
  auto_updates true
  depends_on macos: :tahoe

  app "Ferry.app"
  binary "#{appdir}/Ferry.app/Contents/Helpers/ferry"

  zap trash: [
    "~/Library/Application Support/Ferry",
    "~/Library/Caches/io.github.tranvix0910.ferry",
    "~/Library/HTTPStorages/io.github.tranvix0910.ferry",
    "~/Library/Preferences/io.github.tranvix0910.ferry.plist",
    "~/Library/Saved Application State/io.github.tranvix0910.ferry.savedState",
  ]

  caveats <<~CAVEATS
    Ferry is not notarized by Apple, so macOS blocks the app and kills the
    ferry CLI (exit 137) until you clear the quarantine flag:
      xattr -dr com.apple.quarantine /Applications/Ferry.app

    SSM features need the AWS CLI v2 and the Session Manager plugin:
      brew install awscli
      brew install --cask session-manager-plugin
  CAVEATS
end
