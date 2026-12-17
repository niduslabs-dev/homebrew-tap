class Device < Formula
  desc "Lets coding agents drive the iOS Simulator and Android emulators"
  homepage "https://github.com/niduslabs-dev/device"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.5.0/device_0.5.0_darwin_arm64.tar.gz"
      sha256 "76641414da2ed355bd6b39c1f2040665e127b7a9b06f78131ca0bba7cb52fd2f"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.5.0/device_0.5.0_darwin_amd64.tar.gz"
      sha256 "326b55db0f90ed8333ace8ff23f1b08f2b016f8d58a481ade1cb1a66912ac0b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.5.0/device_0.5.0_linux_arm64.tar.gz"
      sha256 "148116bab4fdf33f24ab572f31090c46b926e82ea28d5a069f5227050590ea97"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.5.0/device_0.5.0_linux_amd64.tar.gz"
      sha256 "fcd3d8f2df61b31cebbae417686da3927e55ed98d78646539f2e49c6f2d137c6"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
