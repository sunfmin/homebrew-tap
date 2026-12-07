class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.55"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.55/agent-cli-0.1.55-macos-universal.tar.gz"
    sha256 "c2a6103badbc50e5de49889cc42afb15bd5aee817662731420fd275b4ef05189"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.55/agent-cli-0.1.55-linux-arm64.tar.gz"
      sha256 "5df2bb32efb66fe3dec905b6489d3e19413e9d099b3bab96a9c46cf384f66a0e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.55/agent-cli-0.1.55-linux-x86_64.tar.gz"
      sha256 "275ee184e46e1c13cd8e02a53961c34aae97d82883429f8aef9358be3b3860f0"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
