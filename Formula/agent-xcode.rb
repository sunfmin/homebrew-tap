class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.30"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.30/agent-xcode-0.1.30-macos-universal.tar.gz"
    sha256 "e7b9306cb41a21afb03fffcc3b9cad213dc15b3eec9a9f8be6ca2bee32d80af1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.30/agent-xcode-0.1.30-linux-arm64.tar.gz"
      sha256 "c7fb77714b8a0bd1a6d904027db8d7eee899d1ca9f5bdbe25d5b1a70aafdc872"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.30/agent-xcode-0.1.30-linux-x86_64.tar.gz"
      sha256 "a10133ccadfe584513d829322a11088260ae6b3632a28be74b8577fd0a2da9f0"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
