class Sendoff < Formula
  # audience: agent
  # agent-when: Use when the owner asks to release command-line tools: it plans versions and order, then tags, publishes and installs them.
  desc "Releases command-line tools through a Homebrew tap, in order, once asked"
  homepage "https://github.com/sunfmin/sendoff"
  version "0.1.1"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/sendoff-v0.1.1/sendoff-0.1.1-macos-arm64.tar.gz"
    sha256 "ba40d1881f63368d1299c548ab36b91a1b9ee505d952c6caf5ba2aee76b6c214"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/sendoff/releases/download/v0.1.1/sendoff-0.1.1-linux-arm64.tar.gz"
      sha256 "1732dea2e7d26dcf9428a1227ac83fb34864445bba684ee23e2093a1a793f527"
    end
    on_intel do
      url "https://github.com/sunfmin/sendoff/releases/download/v0.1.1/sendoff-0.1.1-linux-x86_64.tar.gz"
      sha256 "acb5f878cebc6b23d238cb15ff1868fea8e9eabff6df3dd17e8b7f8e2bfb5e18"
    end
  end

  def install
    bin.install "sendoff"
  end

  test do
    assert_equal "sendoff #{version}", shell_output("#{bin}/sendoff --version").strip
  end
end
