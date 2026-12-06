class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.27"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.27/agent-xcode-0.1.27-macos-universal.tar.gz"
    sha256 "0353007e39d4e05830f48b42dee06ac0e8603aacd2ddd5da03bd90f819b091fd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.27/agent-xcode-0.1.27-linux-arm64.tar.gz"
      sha256 "a77af215446e40d1611b13821c7a4306a18398eb80daee3a51c01875dac372c3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.27/agent-xcode-0.1.27-linux-x86_64.tar.gz"
      sha256 "9c8ace017dadd18deefe98171db0201512b932ce2a6c9db355db7f3659a19068"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
