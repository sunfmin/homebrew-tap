class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.2"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.2/agent-xcode-0.1.2-macos-universal.tar.gz"
    sha256 "344a11f8d370ce800c761e9013ed338fcb7218e2d95008758378c6fc173551b0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.2/agent-xcode-0.1.2-linux-arm64.tar.gz"
      sha256 "e28cfbc091efa54fce8bedcf5e4a3bf1b499024e19ae6421ada4a433e1c4071c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.2/agent-xcode-0.1.2-linux-x86_64.tar.gz"
      sha256 "e0617995b244833e3feb65799f02ea30c1e5e8f9e9e2a5462af8c6f37b62c89b"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
