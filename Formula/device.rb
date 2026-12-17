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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.6.0/device_0.6.0_darwin_arm64.tar.gz"
      sha256 "0191b5d5c4fd577889fffbd6fb35f980aa5b5609795cfb6ccddbbae7a8b73af8"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.6.0/device_0.6.0_darwin_amd64.tar.gz"
      sha256 "7d2f10a468f91359da0f1b073c2d0e1db38462ef64fc752687afa4b6e44b2b65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.6.0/device_0.6.0_linux_arm64.tar.gz"
      sha256 "beb187f3413598aa0a60ce32dec234508f1248a53156b41bb03f8f58be8f0071"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.6.0/device_0.6.0_linux_amd64.tar.gz"
      sha256 "6f42df467f050ee6ab3d2605cec4a11d2c8a2ee7f9a283f0c3c901aa6ea88520"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
