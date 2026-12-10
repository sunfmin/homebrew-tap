class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.83"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.83/agent-xcode-0.1.83-macos-universal.tar.gz"
    sha256 "8f7bc297b7defdcc8d80c7ab6d7fc502dfa91582731a8836f18c01682836da33"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.83/agent-xcode-0.1.83-linux-arm64.tar.gz"
      sha256 "6cc7e33c76e722d412962d7f85abdee5465bb8e5b25246ce1e9013450e62cbae"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.83/agent-xcode-0.1.83-linux-x86_64.tar.gz"
      sha256 "232082a5fd0a53aff0b9ba80407378861e6e271ee898be9056a3dee89d00ee31"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
