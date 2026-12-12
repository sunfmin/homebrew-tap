class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.92"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.92/agent-xcode-0.1.92-macos-universal.tar.gz"
    sha256 "f1a2ca1986fbe1677227049949c18e4e33a52b0f45287148053d66c888e28a96"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.92/agent-xcode-0.1.92-linux-arm64.tar.gz"
      sha256 "d8a3359c03cef865dcb4b09f42fc212f64ffbe6335f40aea05c4f651e0dd3608"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.92/agent-xcode-0.1.92-linux-x86_64.tar.gz"
      sha256 "a4f2929199aad694fdf72c3d525047cd5ac0e1d7655845d01a816dfc1d541c7f"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
