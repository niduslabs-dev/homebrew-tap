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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.22.0/device_0.22.0_darwin_arm64.tar.gz"
      sha256 "3194a2ce2366b4cb426b35428dcb960f56f8db3a60ae901dc5172ca56f31d5b2"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.22.0/device_0.22.0_darwin_amd64.tar.gz"
      sha256 "541c22e5bf2dc9723afc6ccd6f785ed766b05c20aaa09b8b0060715845a67047"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.22.0/device_0.22.0_linux_arm64.tar.gz"
      sha256 "c06713b8e46797425fc75924b984f362a623e6441adce7a39192a60aadc92b92"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.22.0/device_0.22.0_linux_amd64.tar.gz"
      sha256 "18f3e4e6c96b861dfe990284a5dde31d39a04e692b852130147b2516dea38b3c"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
