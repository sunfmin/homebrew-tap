class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.19"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.19/agent-xcode-0.1.19-macos-universal.tar.gz"
    sha256 "56ee294e9f54a2286b23ce2c225284c63a6f1e4a67001d1b5701251a8443ff29"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.19/agent-xcode-0.1.19-linux-arm64.tar.gz"
      sha256 "3c333932632baeb3cb5d267088bee60991354703ebceb7fdf96855da5f347ea3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.19/agent-xcode-0.1.19-linux-x86_64.tar.gz"
      sha256 "caeb381c44e091733c5c7c23cd759b1574e87de58b5c9bdff29f36165de0da47"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
