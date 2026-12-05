class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.13"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.13/agent-xcode-0.1.13-macos-universal.tar.gz"
    sha256 "0417981191dc712cb5edb0759a1d7f567a3c281d0663015a0d210d52058746f0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.13/agent-xcode-0.1.13-linux-arm64.tar.gz"
      sha256 "9a20de0511496c049406eec6c321af42cd27a5dcc8e7f7f2847ff35851b41b56"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.13/agent-xcode-0.1.13-linux-x86_64.tar.gz"
      sha256 "ab04d3c3ef0a6657d2a4876a4a5ea1570740be7a3bd9ed1e7bf2e8a312cac569"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
