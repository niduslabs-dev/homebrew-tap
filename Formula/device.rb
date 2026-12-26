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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.18.2/device_0.18.2_darwin_arm64.tar.gz"
      sha256 "535791e081a5a3e6f2cb728fc7f1aa732b4ba670a37719a4fd41066e24aa1721"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.18.2/device_0.18.2_darwin_amd64.tar.gz"
      sha256 "971d7cdb3b25f66c4b21355583e70b67f00aeed57071831e7bcb3c9b39113e6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.18.2/device_0.18.2_linux_arm64.tar.gz"
      sha256 "c6a59d7734967aee17da9cd28c12f070210a1af0ee660959cb3caa27e685b7df"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.18.2/device_0.18.2_linux_amd64.tar.gz"
      sha256 "a4e51ba59d71dc8ad256549cc63470424ee8857222776121c209386c2a78f9db"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
