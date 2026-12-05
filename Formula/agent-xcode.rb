class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.21"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.21/agent-xcode-0.1.21-macos-universal.tar.gz"
    sha256 "2604fd4bf93c996b5e8ec144e41d3263a17842f01e6d9f7708a69106e83d3e07"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.21/agent-xcode-0.1.21-linux-arm64.tar.gz"
      sha256 "9861dac22c03f58c5e22c76e84515cc3848dc0ac442b5137e971c8d2b44f39c6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.21/agent-xcode-0.1.21-linux-x86_64.tar.gz"
      sha256 "6919de75f4144526dc7914553aa80fd2077a25b8ee6c60462bc73e311c66d0d8"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
