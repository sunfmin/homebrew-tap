class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.15"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.15/simhangar-0.1.15-macos-arm64.tar.gz"
    sha256 "a21fce924fb37947ac314c7e7a65c7aef05d04899e94b4c3d318b6eda1b8f586"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.15/simhangar-0.1.15-linux-arm64.tar.gz"
      sha256 "989003ccd58795baa38ec8680fab13eef166c679dd41356b6eac03ca8c42931d"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.15/simhangar-0.1.15-linux-x86_64.tar.gz"
      sha256 "a9349581f37af998e3c314dcadef3de98a0d75fc4d3dba6496dee6b01c9545fc"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
