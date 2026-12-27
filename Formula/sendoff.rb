class Sendoff < Formula
  # audience: agent
  # agent-when: Use when the owner asks to release command-line tools: it plans versions and order, then tags, publishes and installs them.
  desc "Releases command-line tools through a Homebrew tap, in order, once asked"
  homepage "https://github.com/sunfmin/sendoff"
  version "0.1.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/sendoff-v0.1.0/sendoff-0.1.0-macos-arm64.tar.gz"
    sha256 "fd21179975421072f61ab3045d65bbd018697f348a2f2a4836649d8895daeb0d"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/sendoff/releases/download/v0.1.0/sendoff-0.1.0-linux-arm64.tar.gz"
      sha256 "6987626e66a436163d38868975a6d435ac1b9e03c6eee3bf653e5ff0daa64b54"
    end
    on_intel do
      url "https://github.com/sunfmin/sendoff/releases/download/v0.1.0/sendoff-0.1.0-linux-x86_64.tar.gz"
      sha256 "e6fee9dd8c415735cf08b191a1d50d7275ae198932413f2c2e4b9a88dbf8190d"
    end
  end

  def install
    bin.install "sendoff"
  end

  test do
    assert_equal "sendoff #{version}", shell_output("#{bin}/sendoff --version").strip
  end
end
