class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.32"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.32/agent-xcode-0.1.32-macos-universal.tar.gz"
    sha256 "6916b41104f1d8675f820687121744bae05deec3eefc41d4f3a01f3ab387d3aa"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.32/agent-xcode-0.1.32-linux-arm64.tar.gz"
      sha256 "431221b8f2ad04e7f811ec36613605004e44d45c982e53fd4d99c63c5eafebb0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.32/agent-xcode-0.1.32-linux-x86_64.tar.gz"
      sha256 "bcc43f45ed39b1a81fb4ae2521b395dd4db73160616ce16c54e7ce8e71c40c0c"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
