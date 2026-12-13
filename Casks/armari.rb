# Rendered by scripts/release/gen-cask.sh from packaging/homebrew/armari.rb.tmpl
# in signalridge/armari on each release. Do not edit by hand.
cask "armari" do
  version "0.1.0"

  on_arm do
    sha256 "5ff3411e5fd3b6eb368d0a2df2c6198554129d5dcb6063fb844bd086b74ec109"
    url "https://github.com/signalridge/armari/releases/download/v#{version}/armari_#{version}_darwin_arm64.zip",
        verified: "github.com/signalridge/armari/"
  end
  on_intel do
    sha256 "36f17f9b5095dc6ee47b46da15d2e4142f1af330b81b6108edf386031ba74265"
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
