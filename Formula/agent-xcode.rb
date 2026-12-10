class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.81"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.81/agent-xcode-0.1.81-macos-universal.tar.gz"
    sha256 "c79501aa9918b42afba45ea036fd68148cf01f847b990235f8e863048786937a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.81/agent-xcode-0.1.81-linux-arm64.tar.gz"
      sha256 "7901ead3a75b86040b179d689feef3b635561882a0879fb03f6b947ed673bd1c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.81/agent-xcode-0.1.81-linux-x86_64.tar.gz"
      sha256 "30fa9918771f09b8e1d8ec39d5f341c8382336cb58024ea8c6aee85f1396b1f7"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
