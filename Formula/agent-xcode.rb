class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.8"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.8/agent-xcode-0.1.8-macos-universal.tar.gz"
    sha256 "e99717a8c1892a22b1d53fd86609c9a059c2be0ec6ea7fecfa92f81f25b4bc68"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.8/agent-xcode-0.1.8-linux-arm64.tar.gz"
      sha256 "e9ccc969d70eacdd63e7df43044af291838edcc15fc8272b2e518a4ae5a12c0b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.8/agent-xcode-0.1.8-linux-x86_64.tar.gz"
      sha256 "ed81f558e4c7feeb60d6f37c73f0cbac76eb6ba73ff7ef6cc0739098d2372f15"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
