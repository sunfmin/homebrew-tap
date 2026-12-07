class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.60"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.60/agent-xcode-0.1.60-macos-universal.tar.gz"
    sha256 "fd5ce073ab2b99a16cdad92f1aa1b9f8fc98baeeb051110890f231272c2ee395"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.60/agent-xcode-0.1.60-linux-arm64.tar.gz"
      sha256 "bb9202712d4faa8ac5519dc0dfd8b729cfaba046b5811a6282387931845b56fc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.60/agent-xcode-0.1.60-linux-x86_64.tar.gz"
      sha256 "b171a98e6656a379bada561358a09a7f7d168b839542de9ff012ee924f7c6478"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
