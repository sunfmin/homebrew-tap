class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.71"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.71/agent-cli-0.1.71-macos-universal.tar.gz"
    sha256 "601720fec61e8949583f73cf8176b6c9e7709fe2c274b9ada71d439ed2a32bdf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.71/agent-cli-0.1.71-linux-arm64.tar.gz"
      sha256 "6840cb7c8679f17f44e499c891bc06e29966934eacb00ff3df1b3a5f6e3690b9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.71/agent-cli-0.1.71-linux-x86_64.tar.gz"
      sha256 "9e064aa2136600ef56bd5856c3227e993533e03c714d9f0b67ecafb760c1d0e5"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
