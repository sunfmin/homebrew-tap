class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.49"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.49/agent-cli-0.1.49-macos-universal.tar.gz"
    sha256 "1517c71741f87ff4ca6b2c2447a66431855ef65088f81dec44d68372512e2657"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.49/agent-cli-0.1.49-linux-arm64.tar.gz"
      sha256 "d9bb571b4bdb90fa5462420f982de49a2a7ee2b43344b971aad7071c1892c84d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.49/agent-cli-0.1.49-linux-x86_64.tar.gz"
      sha256 "d12caf90fcd55f70d5469e108756a45e78039100198c0cff7bbbe77a1b8f12d1"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
