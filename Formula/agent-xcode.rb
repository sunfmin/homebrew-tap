class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.23"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.23/agent-xcode-0.1.23-macos-universal.tar.gz"
    sha256 "7f8fa23e272162e7f17169eeef0cbd1c89e200c03153c91c875808fcb6884f8a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.23/agent-xcode-0.1.23-linux-arm64.tar.gz"
      sha256 "6e5bb2c7346060d4e03b78e292ea88f6defa617d3ccf7d8863c20b1e4e72af46"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.23/agent-xcode-0.1.23-linux-x86_64.tar.gz"
      sha256 "e460cfe429d4d1939c78c80063752dceb8b55200f5472ee5f8bfe6ec80df6d6f"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
