class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.61"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.61/agent-xcode-0.1.61-macos-universal.tar.gz"
    sha256 "22803a4e4d93693eec430827f7101f8b4409c744aed82b2c8c36ba70a591625e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.61/agent-xcode-0.1.61-linux-arm64.tar.gz"
      sha256 "017bb72258877264ed07026b2adbad65bd09094858450f5e96dab360a9ab67b4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.61/agent-xcode-0.1.61-linux-x86_64.tar.gz"
      sha256 "82f2aa201f8a61a3aea283c6f54728349f36f4d05ce5352d67a945402d6032f0"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
