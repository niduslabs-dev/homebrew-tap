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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.17.0/device_0.17.0_darwin_arm64.tar.gz"
      sha256 "356b7c9418662e6b18a4a81c0405a88d375bdc8573ef359b998d36e3539098d3"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.17.0/device_0.17.0_darwin_amd64.tar.gz"
      sha256 "dca14e78a31f3f084d6741e39e9311eb66ffa046c7e08a5b385f54c82a2d0571"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.17.0/device_0.17.0_linux_arm64.tar.gz"
      sha256 "e361c5b711518802b70225107fb911eba3e19958eabf668b3ac7562fe1a17ced"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.17.0/device_0.17.0_linux_amd64.tar.gz"
      sha256 "bb8b2907cef99da5ab8b3c9a0d23c770b9a6fa277b8c1112265a8aa8a97e4a37"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
