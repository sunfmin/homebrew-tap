class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.59"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.59/agent-cli-0.1.59-macos-universal.tar.gz"
    sha256 "466134b3fc4a72154d591634a3b7e6236254f662a283bae91e8a50b9499cf691"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.59/agent-cli-0.1.59-linux-arm64.tar.gz"
      sha256 "a16fa2d9cbfe5812e260aa02ab6988017bc526ba49d9b412365f0f03f8154799"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.59/agent-cli-0.1.59-linux-x86_64.tar.gz"
      sha256 "7689852dad3d4af1fb4ac4f408ebc3e69cb5f46e5529811b2e73e06737b2e4c8"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
