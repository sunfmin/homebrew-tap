class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.41"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.41/agent-cli-0.1.41-macos-universal.tar.gz"
    sha256 "54e6a2ec23e16faa34bbca8da1a70a2a8534a8855f03e686b120741d6362c56c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.41/agent-cli-0.1.41-linux-arm64.tar.gz"
      sha256 "4326a8f7b7c166aadea05e2b080e044c1eaf6357d62bcf99ebbebf3f05e27179"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.41/agent-cli-0.1.41-linux-x86_64.tar.gz"
      sha256 "b6037283466f6d832f412d23eff300a853452d5c9a35a28f083270ab715c1696"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
