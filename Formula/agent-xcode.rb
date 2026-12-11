class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.87"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.87/agent-xcode-0.1.87-macos-universal.tar.gz"
    sha256 "8eb7581aa1d883be0dd1a6ba9df8b5eea3d0d2e28e2f19e42f6d3d4d0007969d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.87/agent-xcode-0.1.87-linux-arm64.tar.gz"
      sha256 "5e4806b9b338c339132d745ee02c2331c324a7c9f2e2a6fcb3a2fd4a52502e59"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.87/agent-xcode-0.1.87-linux-x86_64.tar.gz"
      sha256 "63a8731240bac0e31306c38b91eb3e6e83aa6501253494e78c3407eb8bc20a50"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
