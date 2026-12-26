class Roadtest < Formula
  # audience: agent
  # agent-when: Use when asked to test an installed macOS or iPhone app on real devices, i.e. before a release ("is this version ready?"), after a test build, as a new user would, after an upgrade, between two Macs or with an older version on the other side, or with the network off, the app killed or the screen locked; to measure its speed against the last release; to retest a fix on the device that showed the problem; or, in Chinese, for 真机测试, 真机实测, 路试, 发布前测试, 新用户走一遍. Not for simulators, unit tests or a web page.
  desc "Tests installed Mac and iPhone apps on real devices before a release"
  homepage "https://github.com/sunfmin/roadtest"
  version "0.1.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/roadtest-v0.1.0/roadtest-0.1.0-macos-arm64.tar.gz"
    sha256 "36f643957e478042d26916a0ec508f24cabc84e007fd7f8b30a0040cec6724e0"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/roadtest/releases/download/v0.1.0/roadtest-0.1.0-linux-arm64.tar.gz"
      sha256 "e7529a7e89094de84d45ebf53c588e882e088f930823649ad1a9d7db72ecd403"
    end
    on_intel do
      url "https://github.com/sunfmin/roadtest/releases/download/v0.1.0/roadtest-0.1.0-linux-x86_64.tar.gz"
      sha256 "a159538bcf4163419991001d5a12f40b2ee0ea15afcd265216ef48a568ec6d3c"
    end
  end

  def install
    bin.install "roadtest"
  end

  test do
    assert_equal "roadtest #{version}", shell_output("#{bin}/roadtest --version").strip
  end
end
