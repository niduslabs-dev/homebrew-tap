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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.10.1/device_0.10.1_darwin_arm64.tar.gz"
      sha256 "4ab516f5eded58799713dea1e50e208ad95100653f7aa62c0614d20c72a32484"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.10.1/device_0.10.1_darwin_amd64.tar.gz"
      sha256 "afeb05acca1d275d934ffd4fc7fa541d16e34d9704d247d6ddacda4c42646bc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.10.1/device_0.10.1_linux_arm64.tar.gz"
      sha256 "a081270c078c229d55f2adf7e5ed05ab5ce09823d797512dc8a39b0c648188aa"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.10.1/device_0.10.1_linux_amd64.tar.gz"
      sha256 "b2b13a5bae06c5941531d94778ce66b6df3ab96119f2029d8da3348a45adb141"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
