class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.24"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.24/agent-cli-0.1.24-macos-universal.tar.gz"
    sha256 "9000503af4f45c989e3369297e6df91e1c1b7d791a10a54dd74abd965e390369"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.24/agent-cli-0.1.24-linux-arm64.tar.gz"
      sha256 "00f2d8fcf99e1d731a66dc95c6795c42a3c7a6080d9ca7ce4ab24cff9675b62c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.24/agent-cli-0.1.24-linux-x86_64.tar.gz"
      sha256 "be25df37d2b70c7e3ae4573855eb594484b2153a2db1db00fcc57f43050a02ed"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
