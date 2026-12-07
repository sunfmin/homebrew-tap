class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.57"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.57/agent-xcode-0.1.57-macos-universal.tar.gz"
    sha256 "93a8579e04f443c640d00ca0f875d6278c4f6518265d27322a4727a4c43e0480"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.57/agent-xcode-0.1.57-linux-arm64.tar.gz"
      sha256 "5d47c002f327d9042eaeefd45820baf81cc023671d76fa28d8b6908baa77171f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.57/agent-xcode-0.1.57-linux-x86_64.tar.gz"
      sha256 "14352dc85e5352c08558e29d2d7d2849107c7ade92e5f4c2e500fcf5a30d1a23"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
