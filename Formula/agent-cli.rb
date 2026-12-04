class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.9"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.9/agent-cli-0.1.9-macos-universal.tar.gz"
    sha256 "4f70d6aa2a53d7f805c44fe048f6a8d54e0ea11cc7f460457f74911f8b90c20a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.9/agent-cli-0.1.9-linux-arm64.tar.gz"
      sha256 "fd46b18aa20efbce321e9c8764da96c34c7f2ac145135a40911bb93879155735"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.9/agent-cli-0.1.9-linux-x86_64.tar.gz"
      sha256 "0e8af82ba0b3b380061c1edad95bf0cde26821d3f39d472219293510aac17322"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
