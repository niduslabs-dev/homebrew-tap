cask "pane" do
  version "1.2.4"
  sha256 "e1f2274fd890ea92e37c6607dcf6e37eb77f83a1e2fe993f8168a787e404cca6"

  url "https://github.com/niduslabs-dev/pane/releases/download/v#{version}/Pane-#{version}.dmg",
      verified: "github.com/niduslabs-dev/pane/"
  name "Pane"
  desc "Mirrors the Android emulator in a native window with a device frame"
  homepage "https://niduslabs.dev/pane"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Pane.app"

  # The launch agent exists only while "Show All Emulators in Pane" is on. Pane puts it
  # back on its next launch, so removing it during an upgrade is fine.
  uninstall launchctl: "dev.niduslabs.pane.takeover-repair",
            quit:      "dev.niduslabs.pane"

  zap trash: [
    "~/Library/Caches/dev.niduslabs.pane",
    "~/Library/LaunchAgents/dev.niduslabs.pane.takeover-repair.plist",
    "~/Library/Logs/Pane",
    "~/Library/Preferences/dev.niduslabs.pane.plist",
  ]

  caveats <<~EOS
    "Show All Emulators in Pane" replaces the Android SDK's emulator command with a
    wrapper. Turn it off in Pane's Settings before you uninstall Pane.

    Uninstalling doesn't touch the SDK. A wrapper left behind runs the real emulator.
    To remove it by hand, in your SDK's emulator folder:
      mv emulator-real emulator
  EOS
end
