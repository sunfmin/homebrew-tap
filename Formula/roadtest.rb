class Roadtest < Formula
  # audience: agent
  # agent-when: Use when testing an installed Mac or iPhone app on real devices before a release or after a fix (真机测试, 路试).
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
