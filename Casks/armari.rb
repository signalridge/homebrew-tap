# Rendered by scripts/release/gen-cask.sh from packaging/homebrew/armari.rb.tmpl
# in signalridge/armari on each release. Do not edit by hand.
cask "armari" do
  version "0.1.4"

  on_arm do
    sha256 "e259fccb6416fe25a18b8945c1ac52da44bc7d987bce57249397475cacdec59d"
    url "https://github.com/signalridge/armari/releases/download/v#{version}/armari_#{version}_darwin_arm64.zip",
        verified: "github.com/signalridge/armari/"
  end
  on_intel do
    sha256 "c84e2184cb04c76c3ae70d7377628c76c884ed6cb021ac77a8f48df1fe2dd5dc"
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
