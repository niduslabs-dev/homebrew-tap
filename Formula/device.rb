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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.16.0/device_0.16.0_darwin_arm64.tar.gz"
      sha256 "3211fe40f578e91dbd3544f64ba067e6aaedef161f8b9976681ae737f75e5252"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.16.0/device_0.16.0_darwin_amd64.tar.gz"
      sha256 "59be487af2a17fd6a40dfdeaafa1f98bf13678d7054f39c7ef126f3bd83ec3bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.16.0/device_0.16.0_linux_arm64.tar.gz"
      sha256 "db0573ab1c9e90ca9dd34c48b1765fb6197309df10f143954c616de15cab032b"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.16.0/device_0.16.0_linux_amd64.tar.gz"
      sha256 "03efeb43397266bfafa1a58c9bebfe0cdf4caa7137b3dc6e9ef0d249a145f962"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
