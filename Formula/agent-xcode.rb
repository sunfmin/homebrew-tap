class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.37"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.37/agent-xcode-0.1.37-macos-universal.tar.gz"
    sha256 "c9703bdc6abf8464e7421195775b78309e1c6d7f12f54bcbd7cbb0e666e10dba"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.37/agent-xcode-0.1.37-linux-arm64.tar.gz"
      sha256 "d6af98136d2f685e8d091f811408bc39ab5b0eb682ea9fc32a3ff8117dcf8bbb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.37/agent-xcode-0.1.37-linux-x86_64.tar.gz"
      sha256 "2b7a7d8d91ec269ef680779cedfb2d1ec81a86b5b4060f746545cbd43a3964c6"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
