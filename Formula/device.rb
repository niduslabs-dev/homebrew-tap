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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.12.0/device_0.12.0_darwin_arm64.tar.gz"
      sha256 "67d34db679e4af9bc1ac5a290af863a4b80b30d5f81fa4a97ac2401f9a0f7cad"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.12.0/device_0.12.0_darwin_amd64.tar.gz"
      sha256 "37674e13ded4b4e11180ac92ade481737dc887b95c13352008ee76bf291bfa3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.12.0/device_0.12.0_linux_arm64.tar.gz"
      sha256 "772876a8038d52a887dd3a3a061f3c242f4b9c5ef76865b80ab496c42dbe4665"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.12.0/device_0.12.0_linux_amd64.tar.gz"
      sha256 "0e6ac085c68837e7728919be8d2d5c27463a81f6c1d10f7fd286f8703c79f53b"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
