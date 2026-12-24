class Simhangar < Formula
  # audience: agent
  # agent-when: Use when a task runs an app, its tests or its screenshots in an iOS or iPadOS simulator on a Mac where simhangar is installed, or needs a simulator with push, photos or another system feature on, instead of creating, booting or erasing one with `xcrun simctl`; or asks why a simulator lease waits, or how many simulators run at once.
  desc "A pool of trimmed iOS simulators, each lease with only the services it needs"
  homepage "https://github.com/sunfmin/simhangar"
  version "0.1.12"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/simhangar-v0.1.12/simhangar-0.1.12-macos-arm64.tar.gz"
    sha256 "21399231a9d4aaf0b84828278616d883256ecb05a956fa68bca4c289c96764d6"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.12/simhangar-0.1.12-linux-arm64.tar.gz"
      sha256 "b18f0e5390c01d121533d45de046b2dd8fa264233c99cc59adbfc59e30a3825a"
    end
    on_intel do
      url "https://github.com/sunfmin/simhangar/releases/download/v0.1.12/simhangar-0.1.12-linux-x86_64.tar.gz"
      sha256 "3f0796cdaf8534e03465fccaf7d1ad940f35fe7e00ed6037d3ea076c78b785ff"
    end
  end

  def install
    bin.install "simhangar"
  end

  test do
    assert_equal "simhangar #{version}", shell_output("#{bin}/simhangar --version").strip
  end
end
