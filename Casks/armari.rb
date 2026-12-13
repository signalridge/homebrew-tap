# Rendered by scripts/release/gen-cask.sh from packaging/homebrew/armari.rb.tmpl
# in signalridge/armari on each release. Do not edit by hand.
cask "armari" do
  version "0.1.1"

  on_arm do
    sha256 "f425c6ab1821755bfd0a9432b78c9cc30e46ab5720ef5fad6f55e8a3d8f10300"
    url "https://github.com/signalridge/armari/releases/download/v#{version}/armari_#{version}_darwin_arm64.zip",
        verified: "github.com/signalridge/armari/"
  end
  on_intel do
    sha256 "4f3d7af6b8a64d98ea529834fdc1c28acfe655af7973b7fe329ea519ace8fee8"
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
