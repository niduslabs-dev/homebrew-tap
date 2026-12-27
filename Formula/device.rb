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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.28.0/device_0.28.0_darwin_arm64.tar.gz"
      sha256 "f20fc41f8335d2ef127b0b75b59862c10c8982dbc5bacb6db5c0bc5e95f4cfe0"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.28.0/device_0.28.0_darwin_amd64.tar.gz"
      sha256 "42e5479c112a4fd223f0add1dcae1c5bddc5b764c7ed9b68a0fbfb3fd7534992"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.28.0/device_0.28.0_linux_arm64.tar.gz"
      sha256 "01cade640a459731240ac369fb81a17a870cd418c0ba2b741a2d4f2a1dcb8ebf"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.28.0/device_0.28.0_linux_amd64.tar.gz"
      sha256 "625c30a3c91eac0da863e63a4b2abcb81e4b397c07fcc4323a33efc7dbe9cd13"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
