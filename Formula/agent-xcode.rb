class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.18"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.18/agent-xcode-0.1.18-macos-universal.tar.gz"
    sha256 "515523b8eabc57961dea92b1630c307a614d53f422378fb284f2a4e8f0ab55f3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.18/agent-xcode-0.1.18-linux-arm64.tar.gz"
      sha256 "5f9d6f94f16e5664f6f615cdd259c4491e634e5ddd590bc9e76ba9a4ac2ab924"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.18/agent-xcode-0.1.18-linux-x86_64.tar.gz"
      sha256 "bcdf59ebb62f0addf69c153760f6b19ef47e551c4437e4a6da9f9b39c5bd6395"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
