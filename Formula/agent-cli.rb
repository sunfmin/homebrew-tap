class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.65"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.65/agent-cli-0.1.65-macos-universal.tar.gz"
    sha256 "6859bf98f67a23c2c81721a0737ebee3ab81df41663ec7cee4c760b316a9920b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.65/agent-cli-0.1.65-linux-arm64.tar.gz"
      sha256 "488afc05a71f9245ded9056552a30cf98211a70a3884efcd19b218baa83da1c5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.65/agent-cli-0.1.65-linux-x86_64.tar.gz"
      sha256 "17c13e17947662d04e4ff6c939b609ec7eb8871340d6753a6991783291a6ac62"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
