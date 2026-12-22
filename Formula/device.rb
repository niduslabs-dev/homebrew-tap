class Device < Formula
  desc "Lets coding agents drive the iOS Simulator and Android emulators"
  homepage "https://niduslabs.dev/device"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.15.0/device_0.15.0_darwin_arm64.tar.gz"
      sha256 "741dccda23aca7be4d9f7fe9f294b35c015887d6294fe28f31a31e1bcf91706b"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.15.0/device_0.15.0_darwin_amd64.tar.gz"
      sha256 "0fea564187dc94f71bfebd9be5138b0be58196d15eb4e2c8119f9d428fcab843"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.15.0/device_0.15.0_linux_arm64.tar.gz"
      sha256 "e31ac5dfaeaa1148fa5f68d9f34960bdf575d75ce650550d926de05e3390bfeb"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.15.0/device_0.15.0_linux_amd64.tar.gz"
      sha256 "606e38adb953bf5533b9d57361a50918d5a4f3a513a67385541f1dba2459493e"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
