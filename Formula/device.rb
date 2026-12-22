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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.8.0/device_0.8.0_darwin_arm64.tar.gz"
      sha256 "59325ccc639723f42f32ed030cc9d3e9e45f03c44bb126f166b6e0ef3a127b9a"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.8.0/device_0.8.0_darwin_amd64.tar.gz"
      sha256 "3733319915567ad7d029c686d2093529b6a8be53aa3a875247ce4f046d308581"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.8.0/device_0.8.0_linux_arm64.tar.gz"
      sha256 "77fdcc27b05c301638f864ff96520017f490c223d3b8247c615bc4124a29430d"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.8.0/device_0.8.0_linux_amd64.tar.gz"
      sha256 "18293fc86998572bef4cafed4ce5e45516251d2664ff628c55447d82aeeeeea6"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
