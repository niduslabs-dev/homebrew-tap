cask "drop" do
  version "1.0.13"
  sha256 "6b323e45cb7e40d78493318fc833baa1610a798ceedd421e23bec34dd688052a"

  url "https://github.com/niduslabs-dev/drop/releases/download/v#{version}/Drop-#{version}.dmg",
      verified: "github.com/niduslabs-dev/drop/"
  name "Drop"
  desc "Installs apps straight from a disk image, without mounting it"
  homepage "https://niduslabs.dev/drop"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Drop.app"

  uninstall quit: "dev.niduslabs.drop"

  zap trash: [
        "~/Library/Application Support/Drop/handled.json",
        "~/Library/Caches/dev.niduslabs.drop",
        "~/Library/Preferences/dev.niduslabs.drop.plist",
      ],
      rmdir: "~/Library/Application Support/Drop"
end
