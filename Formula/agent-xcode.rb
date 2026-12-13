class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.96"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.96/agent-xcode-0.1.96-macos-universal.tar.gz"
    sha256 "173b261a0df59ec85c2e34a56828e70263a4daa4ed0b327c1b4a4dc2a2ead228"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.96/agent-xcode-0.1.96-linux-arm64.tar.gz"
      sha256 "c00e1e6e8ff4c908f23550b741b7ceaf0a77d2393eecb8c53e379ff3e72f1601"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.96/agent-xcode-0.1.96-linux-x86_64.tar.gz"
      sha256 "99d31c86ade5a8fac0727d27ffe2e1cdb6388218f5988756c043cd8a5bc10e53"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
