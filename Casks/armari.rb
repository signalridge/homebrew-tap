# Rendered by scripts/release/gen-cask.sh from packaging/homebrew/armari.rb.tmpl
# in signalridge/armari on each release. Do not edit by hand.
cask "armari" do
  version "0.4.0"

  on_arm do
    sha256 "708a2149bba2118164d3dfe71bf2cfebecb488238de1ec0b3fb95163bf6e71e2"
    url "https://github.com/signalridge/armari/releases/download/v#{version}/armari_#{version}_darwin_arm64.zip",
        verified: "github.com/signalridge/armari/"
  end
  on_intel do
    sha256 "d44c5ebbeb12fe8c57fd8ddb1c899e1aca995f9784c33b14c580d3f9fe2e2ba0"
    url "https://github.com/signalridge/armari/releases/download/v#{version}/armari_#{version}_darwin_amd64.zip",
        verified: "github.com/signalridge/armari/"
  end

  name "armari"
  desc "Local-first reference manager with full-text search and MCP"
  homepage "https://github.com/signalridge/armari"

  livecheck do
    skip "Auto-generated on release."
  end

  depends_on macos: ">= :ventura"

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
