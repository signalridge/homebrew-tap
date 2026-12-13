# Rendered by scripts/release/gen-cask.sh from packaging/homebrew/armari.rb.tmpl
# in signalridge/armari on each release. Do not edit by hand.
cask "armari" do
  version "0.1.2"

  on_arm do
    sha256 "3fe2b7a5adc8308d936035229ada2ca1f2c63ed8593f3cd9ce88cc3c229fce06"
    url "https://github.com/signalridge/armari/releases/download/v#{version}/armari_#{version}_darwin_arm64.zip",
        verified: "github.com/signalridge/armari/"
  end
  on_intel do
    sha256 "d191a8b07d5b203bd4e9fc0db51c38f0d08b57758f22611e2291afe77c807acb"
    url "https://github.com/signalridge/armari/releases/download/v#{version}/armari_#{version}_darwin_amd64.zip",
        verified: "github.com/signalridge/armari/"
  end

  name "armari"
  desc "Local-first reference manager with full-text search and MCP"
  homepage "https://github.com/signalridge/armari"

  livecheck do
    skip "Auto-generated on release."
  end

  depends_on macos: ">= :monterey"

  app "armari.app"
  # The desktop app and the CLI are the same binary.
  binary "#{appdir}/armari.app/Contents/MacOS/armari", target: "armari"

  postflight do
    # armari is ad-hoc signed but not notarized (no Apple Developer account yet),
    # so Gatekeeper would refuse the first launch of a quarantined app.
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/armari.app"]
  end

  # Only the app's own caches and preferences; never the library (~/armari) or
  # ~/Library/Application Support/armari, which hold the user's data.
  zap trash: [
    "~/Library/Caches/com.signalridge.armari",
    "~/Library/HTTPStorages/com.signalridge.armari",
    "~/Library/Preferences/com.signalridge.armari.plist",
    "~/Library/Saved Application State/com.signalridge.armari.savedState",
    "~/Library/WebKit/com.signalridge.armari",
  ]
end
