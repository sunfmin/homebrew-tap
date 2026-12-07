class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.45"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.45/agent-xcode-0.1.45-macos-universal.tar.gz"
    sha256 "863eb780db6aaab6d29b37843cda4159509bec9f28d64b80b23dd493af67258d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.45/agent-xcode-0.1.45-linux-arm64.tar.gz"
      sha256 "68bd3fda2a9f825e3189fd740d3414dc0f4e71a6c371778804e5eba8486ee878"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.45/agent-xcode-0.1.45-linux-x86_64.tar.gz"
      sha256 "8036f2c5f5cc89cf8c00f0098a751e0cf91d7ea8308b6c54f2fcefe1193696a8"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
