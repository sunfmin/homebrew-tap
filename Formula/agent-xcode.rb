class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.62"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.62/agent-xcode-0.1.62-macos-universal.tar.gz"
    sha256 "95eccdf37ae2b903f2565866e67fc1d0f2cc21711b52930607a1f9280e3fa0aa"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.62/agent-xcode-0.1.62-linux-arm64.tar.gz"
      sha256 "6621848ae1a34589e37a06306aab3a527b53fc035196b3d31d92869dcb7759e8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.62/agent-xcode-0.1.62-linux-x86_64.tar.gz"
      sha256 "2c2e87225a7c3e0b772cb678b45ebf59adbd1ef2dd85b873e86976a4f7aaa2e1"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
