class AgentXcode < Formula
  desc "Builds, tests and render-checks Apple-platform apps through a gate agents run"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.132"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.132/agent-xcode-0.1.132-macos-universal.tar.gz"
    sha256 "9157a1373fb22e6549c8fc1f5530930d8d76671721a074888ab45c6039115520"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.132/agent-xcode-0.1.132-linux-arm64.tar.gz"
      sha256 "d046ada203e6a347ba5e02b1306eb236f53ca9bf677cfd5e402fcd2db91e62e9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.132/agent-xcode-0.1.132-linux-x86_64.tar.gz"
      sha256 "1bb494f9c93802bd557e57a64d268cb5a9b51722a47a294832db34fde7ecd585"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
