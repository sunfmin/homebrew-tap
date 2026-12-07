class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.61"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.61/agent-cli-0.1.61-macos-universal.tar.gz"
    sha256 "2a89573cddde10f183006f58e4aeea616f6f983ccc5514da91bba67f16d405cc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.61/agent-cli-0.1.61-linux-arm64.tar.gz"
      sha256 "a879e334566a7a8a1002bb20fb8d368c2a1b52567fdfab7dfed768027eb98146"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.61/agent-cli-0.1.61-linux-x86_64.tar.gz"
      sha256 "7868bd57637d19412233ff94b167fbf7e481606433dbf16fffce2fa83621c9da"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
