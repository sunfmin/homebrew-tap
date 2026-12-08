class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.66"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.66/agent-xcode-0.1.66-macos-universal.tar.gz"
    sha256 "7bf3d1bb82e94de636364aed636aeb3c4235e69758dbfdd3950bd89b5e6de02d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.66/agent-xcode-0.1.66-linux-arm64.tar.gz"
      sha256 "b06a1628c06bb3747204035faebd9898578a8284af2b78cf615e69a78bc06688"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.66/agent-xcode-0.1.66-linux-x86_64.tar.gz"
      sha256 "8f744ff08f5a778713bae5d49fb773c0ff20dcabe7d69ffcabb84a80c2c226ee"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
