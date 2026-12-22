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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.11.0/device_0.11.0_darwin_arm64.tar.gz"
      sha256 "a8b235cdc13cf74904411da6df4a879687f328c4ff49df0e4d51d028af2b7676"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.11.0/device_0.11.0_darwin_amd64.tar.gz"
      sha256 "53af73e9f4b059586ffb75cf83706fd6c362240a10483f68a87b9c15edb06c10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.11.0/device_0.11.0_linux_arm64.tar.gz"
      sha256 "b0a0dd11b7f88ab736a4d71b6d1c591f989a42d894e55decf0b7e62c128c69f2"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.11.0/device_0.11.0_linux_amd64.tar.gz"
      sha256 "f62eb54a36b33a8af575dcc027824182d41fc5d358746710ffc7565b591abaa2"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
