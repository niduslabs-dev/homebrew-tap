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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.10.0/device_0.10.0_darwin_arm64.tar.gz"
      sha256 "25c7910f1d1190b4d70cdf5add6ec901a572992d57c957e34f908f3e75ebb800"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.10.0/device_0.10.0_darwin_amd64.tar.gz"
      sha256 "b2ceedee9643c0aa45b0b6817a2c5e0a321bdf7c05498d92f2e9d75c40cc53a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.10.0/device_0.10.0_linux_arm64.tar.gz"
      sha256 "5e494d2973658024aacc4a88146ac57ea414a25a737b748f964e5526f78fa7eb"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.10.0/device_0.10.0_linux_amd64.tar.gz"
      sha256 "0632ed05d5a377a1dbf477904b6699320f107813cea6780fad69c24fda790277"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
