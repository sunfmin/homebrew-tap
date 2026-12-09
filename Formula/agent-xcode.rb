class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.77"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.77/agent-xcode-0.1.77-macos-universal.tar.gz"
    sha256 "2acc40ae8781589ada15d743a1229409ee8f17e99d59c656f5addf83d1c694db"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.77/agent-xcode-0.1.77-linux-arm64.tar.gz"
      sha256 "a59003993653274662ef02c9068c008a68bdc00a3f1c5f4bf0776a637302c415"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.77/agent-xcode-0.1.77-linux-x86_64.tar.gz"
      sha256 "54c3a1682a07d3f1508546fea733c12450b98ec9bb86cd9cdddfe6b296a97304"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
