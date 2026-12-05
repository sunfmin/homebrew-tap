class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.9"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.9/agent-xcode-0.1.9-macos-universal.tar.gz"
    sha256 "0854f812056bf2ad6d0dd53ad5477b41f1026315d9ff7cd7fb000c6c2802242d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.9/agent-xcode-0.1.9-linux-arm64.tar.gz"
      sha256 "8109f62c6bffce737a2e378febed42e653027c9afd4f7b805bbee3590fb933a6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.9/agent-xcode-0.1.9-linux-x86_64.tar.gz"
      sha256 "1f874eb44d26ab87541e68243488ce534781772a5f6d8e7b9608d9674aaeaa2f"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
