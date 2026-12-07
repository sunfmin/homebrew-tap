class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.56"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.56/agent-xcode-0.1.56-macos-universal.tar.gz"
    sha256 "7e11b80c4850ea19b746c32eb25f0839c05cd1da9a966f84af16700f5765b162"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.56/agent-xcode-0.1.56-linux-arm64.tar.gz"
      sha256 "bb0239b6925f6d0abc37c2cadbdd31b4c8886c00f7ea8829b36fee7ce59d7ee9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.56/agent-xcode-0.1.56-linux-x86_64.tar.gz"
      sha256 "8af603ed14eeeead23667cfbf34dfc98a6adb1830f42d12ec61151769eaf67f2"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
