class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.69"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.69/agent-xcode-0.1.69-macos-universal.tar.gz"
    sha256 "fb5d07120533f53fd758744ddb8fcda3e249e7e936ff60659b1ec053a3691ed3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.69/agent-xcode-0.1.69-linux-arm64.tar.gz"
      sha256 "ee7556a2afa95ff8e8efaefa69a1b4540d8a38df17e1cebc1cfbc836cb2164ae"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.69/agent-xcode-0.1.69-linux-x86_64.tar.gz"
      sha256 "3fe845ea1fcc3c46a9b234ae593a83054fbcc998722e941c24f88d8f2556b99a"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
