class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.40"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.40/agent-xcode-0.1.40-macos-universal.tar.gz"
    sha256 "fff853faf7d18363bdefd1cd0ef3e40c85cc77d220577f1ca12b2cd881216156"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.40/agent-xcode-0.1.40-linux-arm64.tar.gz"
      sha256 "c7de498a68c0a586bb92e8cb0fa5d3f3f38f2c2fba984a2a6f9bd6d7a7f9c195"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.40/agent-xcode-0.1.40-linux-x86_64.tar.gz"
      sha256 "001c5c55e90b4696a20d16011fee21f2d641045e07804a67c4bfefe9bfb548da"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
