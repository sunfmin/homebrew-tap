class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.70"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.70/agent-xcode-0.1.70-macos-universal.tar.gz"
    sha256 "e679ff9fa07dac83b8ff07fd2ad920f8d4fb5860d7c88d85df08566efc9f57e9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.70/agent-xcode-0.1.70-linux-arm64.tar.gz"
      sha256 "ca98312c22a417875f21d2b5f0fe3e5586cf946124a4c29dbd9c4e433a3b70f1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.70/agent-xcode-0.1.70-linux-x86_64.tar.gz"
      sha256 "0a13587fb18e828e1a63b1094aa1a2efaad57648df519736d75e94eebc30b5e4"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
