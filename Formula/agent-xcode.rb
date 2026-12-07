class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.52"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.52/agent-xcode-0.1.52-macos-universal.tar.gz"
    sha256 "92445beb7ca92bd8a4e92589515ec649de75ef63a42e385d261f4c9b1d7f1750"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.52/agent-xcode-0.1.52-linux-arm64.tar.gz"
      sha256 "d857b872c36f024ea455506ccf5db49120a945670cc78e4437b2f1650091d6a9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.52/agent-xcode-0.1.52-linux-x86_64.tar.gz"
      sha256 "7150cfde1fc7ccd64c839a7d75cfd6312f232d6b021cfe21b91d21155902c84c"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
