class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.58"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.58/agent-cli-0.1.58-macos-universal.tar.gz"
    sha256 "7d16fdc3adf60f4c2b2b33d0275af4c588f36aee83143c0e24c7a0e1f64e544b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.58/agent-cli-0.1.58-linux-arm64.tar.gz"
      sha256 "2e9a453cfd6fe5b0ddb511bb469daa48b6e025c3e00358d64e07029892df6de5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.58/agent-cli-0.1.58-linux-x86_64.tar.gz"
      sha256 "01ac1ad0f391ccc674dcb24b2acc95ef304f28ceab36ba9eb40dec03eecc92b4"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
