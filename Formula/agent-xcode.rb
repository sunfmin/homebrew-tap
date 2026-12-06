class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.38"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.38/agent-xcode-0.1.38-macos-universal.tar.gz"
    sha256 "437c9353f6a1b2a1320fb6ad740c9fec39bf3c1ba6028c8fdae51f00e4b296f2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.38/agent-xcode-0.1.38-linux-arm64.tar.gz"
      sha256 "cb1279cab773e3065b3f85daa5ce4718d5f833dce60d393f74bbfb0ec6794225"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.38/agent-xcode-0.1.38-linux-x86_64.tar.gz"
      sha256 "12250d5e3ca65519ce6084e050ebac2bad12147842f404cc98fc8afb3d7f7027"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
