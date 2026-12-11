class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.84"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.84/agent-xcode-0.1.84-macos-universal.tar.gz"
    sha256 "bec1a3084cadd483f760a43e6a6630cb2b02bf9e29320fe45779c715c184dbcd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.84/agent-xcode-0.1.84-linux-arm64.tar.gz"
      sha256 "e1f0de32f6decd1e599e31b792265e38fc7798f7d49e87e2bb13abddb891eee1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.84/agent-xcode-0.1.84-linux-x86_64.tar.gz"
      sha256 "5852d54bb27d72420e8fa7c2c8134d9508802833500d746eec7a2de27613c159"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
