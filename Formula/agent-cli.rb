class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.47"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.47/agent-cli-0.1.47-macos-universal.tar.gz"
    sha256 "43429fd65874e594903de6c997c115f5ada9f5b2666a3415c62e32c25a155a61"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.47/agent-cli-0.1.47-linux-arm64.tar.gz"
      sha256 "ca8438835f5cf0496b30ac5da311574772758a1da258990b2010eef4bf8d9024"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.47/agent-cli-0.1.47-linux-x86_64.tar.gz"
      sha256 "74a5c956d0d30790663b66af343507c625067ff951acd7e0dbcfcd1cfdb5405a"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
