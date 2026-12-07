class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.57"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.57/agent-cli-0.1.57-macos-universal.tar.gz"
    sha256 "96dfbc8adfc0791d8cca5988d469d234901f05d4c5863b869a58a4d9d78a6c1e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.57/agent-cli-0.1.57-linux-arm64.tar.gz"
      sha256 "2d04049707b83b67e7ed7f19c0fa9c7dcdf3ad4f0a19734dcd4a477449eafc1e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.57/agent-cli-0.1.57-linux-x86_64.tar.gz"
      sha256 "0f63c8aee068fa5474a827095d628d23da72822a382dd5aee2001bc487c853e6"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
