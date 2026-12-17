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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.7.0/device_0.7.0_darwin_arm64.tar.gz"
      sha256 "e5d12050b3b47515847cb473cad67df427459394fc570308b8ab9b9fbab9351e"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.7.0/device_0.7.0_darwin_amd64.tar.gz"
      sha256 "d0dd996a34c5535d9e6501024ac0ab239092629d46bd39951bbc49e6374d3ba0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.7.0/device_0.7.0_linux_arm64.tar.gz"
      sha256 "3d1ddf442c9657a8d301ab370ac795af2227b11d637c126f4b84358863b926a1"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.7.0/device_0.7.0_linux_amd64.tar.gz"
      sha256 "6eb027d4f116869f5943b7f3fd05e1927d40ffa16d7038b8a898fecef72fced5"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
