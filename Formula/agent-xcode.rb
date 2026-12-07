class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.50"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.50/agent-xcode-0.1.50-macos-universal.tar.gz"
    sha256 "b1ce6c378c93e3d296a45769aa088cef6e92f0fb8c7229c3b59b72a95909ab2e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.50/agent-xcode-0.1.50-linux-arm64.tar.gz"
      sha256 "5dad5f8c0a05651e4c9ce9476813d1ed33d8277b09c6c946b1af5c1cbf764d61"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.50/agent-xcode-0.1.50-linux-x86_64.tar.gz"
      sha256 "a934cedc670681ff01411dc8508e3bea7defa3fdc38b230428cbd6231101dd83"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
