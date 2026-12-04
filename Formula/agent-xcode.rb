class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.0"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.0/agent-xcode-0.1.0-macos-universal.tar.gz"
    sha256 "89af6067f599ee2a29ff0ec7c68042b7a9ce8ecc3cd7ec62244eb4011ac07c4b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.0/agent-xcode-0.1.0-linux-arm64.tar.gz"
      sha256 "1c8af4161ba14129c78ed8a9215f61354d7d0ac6833ced8dfe9a0f572055c4db"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.0/agent-xcode-0.1.0-linux-x86_64.tar.gz"
      sha256 "1a19a0e2b1dfd89e3e62d74fe2f18ea4d175bf9539c5b189d33a24711fc7ea23"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
