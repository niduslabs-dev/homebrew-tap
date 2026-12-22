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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.14.0/device_0.14.0_darwin_arm64.tar.gz"
      sha256 "79e386dde4401b41416c83e6a0a9d0e2b59b4ef2573d83b9c8c96f4141d69461"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.14.0/device_0.14.0_darwin_amd64.tar.gz"
      sha256 "08b48efd73cf4cc069e1a172e1ba682d6c2ebf791879a9e6d19778e426fcd5c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.14.0/device_0.14.0_linux_arm64.tar.gz"
      sha256 "a2225865678e070cf3da72cdb99acca4fda4711b7634e87a9e932534d020a872"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.14.0/device_0.14.0_linux_amd64.tar.gz"
      sha256 "fa91c7e5093ce548258efc8b54b0fbe04c817fab2609abc1cc18ece0141cf9b2"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
