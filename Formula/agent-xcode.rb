class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.1"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.1/agent-xcode-0.1.1-macos-universal.tar.gz"
    sha256 "9e1f1d98d16bed1327381b624b6b3121fe5faa857df86c01a393f35f0b2ac4d7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.1/agent-xcode-0.1.1-linux-arm64.tar.gz"
      sha256 "36298f27c5a1b52bd093a60671563323b01aff7fe079d8e9e39b35fdddbf1b6f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.1/agent-xcode-0.1.1-linux-x86_64.tar.gz"
      sha256 "a0c2cf892bbdceca28018ab061e6c765426b13dcdebe297254fe68fa2dad7f02"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
