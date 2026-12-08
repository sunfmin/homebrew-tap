class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.65"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.65/agent-xcode-0.1.65-macos-universal.tar.gz"
    sha256 "00176387a38d2d49c22f0eda7136f1821b34414ebe097a22cc8a664ecdd25d2e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.65/agent-xcode-0.1.65-linux-arm64.tar.gz"
      sha256 "2c0e32c85dd08c5b062e2d2c3762163b7647490ec002e7afc84ad8d99acb418c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.65/agent-xcode-0.1.65-linux-x86_64.tar.gz"
      sha256 "e0dc8cdb11a1fc1d5281cbfacea466e874aad4e5cfe6693b2dd520126240ad8d"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
