class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.15"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.15/agent-cli-0.1.15-macos-universal.tar.gz"
    sha256 "15fcf66f01ab0fa464582a51a42025813273cb454fa8082ed22c25e609862034"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.15/agent-cli-0.1.15-linux-arm64.tar.gz"
      sha256 "f2ec119fee7a9dd31a12c33c0250f58dc019ad5e6f1018112b0d98bfbcd6f915"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.15/agent-cli-0.1.15-linux-x86_64.tar.gz"
      sha256 "1f4de8d1e2e082d73856154d8292ac2c3c513e8368d700230a3a45cab20f7804"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
