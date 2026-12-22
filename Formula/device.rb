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
      url "https://github.com/niduslabs-dev/device/releases/download/v0.9.1/device_0.9.1_darwin_arm64.tar.gz"
      sha256 "c5ed14a8b6678be92ae2053c667dfc4322795d31fae5af759c56bc9d85fee59c"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.9.1/device_0.9.1_darwin_amd64.tar.gz"
      sha256 "0df4d3388a62bc7bacfe94ec671a94ac93dade22a73032d969ea9a9d50a52403"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.9.1/device_0.9.1_linux_arm64.tar.gz"
      sha256 "97bdd9574f781ec920d653ab3c7b8223f69d6f474ffa0a384cceb0f335443003"
    end
    on_intel do
      url "https://github.com/niduslabs-dev/device/releases/download/v0.9.1/device_0.9.1_linux_amd64.tar.gz"
      sha256 "db577289878d5a2e619b8a01cf496dd80f26caa846506ab0a6dc047b6ea68c3f"
    end
  end

  def install
    bin.install "device"
  end

  test do
    assert_equal "device #{version}", shell_output("#{bin}/device --version").strip
  end
end
