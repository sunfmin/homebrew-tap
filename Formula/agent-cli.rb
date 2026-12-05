class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.22"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.22/agent-cli-0.1.22-macos-universal.tar.gz"
    sha256 "168234193b87dc5bceb699d496e50abc1a90e09bb36f781bf9b34c0e9e75ae80"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.22/agent-cli-0.1.22-linux-arm64.tar.gz"
      sha256 "a642b3908c3998dac404abcbbed05b429ed625c72b77bab91e2fc3cb0eaf1521"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.22/agent-cli-0.1.22-linux-x86_64.tar.gz"
      sha256 "08061d773fc5f2a3a806bc0b9454700dc8a17622dc93b374112bc5cd64942cec"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
