class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.11"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.11/agent-xcode-0.1.11-macos-universal.tar.gz"
    sha256 "9bbd2ffbca31516acf5124757e177b3ebd029660a52bb5c40152bc3e224b0ae3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.11/agent-xcode-0.1.11-linux-arm64.tar.gz"
      sha256 "4fa7033a935a77c7a6f083b2df6294b9fb8631f5bd44206bda32a166b1ecaa09"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.11/agent-xcode-0.1.11-linux-x86_64.tar.gz"
      sha256 "23093e3846b9450acec4aeda2b46afbba7400d820cb07b7874db0de74500febd"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
