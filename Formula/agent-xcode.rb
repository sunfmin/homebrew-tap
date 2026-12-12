class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.93"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.93/agent-xcode-0.1.93-macos-universal.tar.gz"
    sha256 "983dc061bd8cbed78873d98f83af4669cd75b62276bf9e0e6b4c5ae81f737497"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.93/agent-xcode-0.1.93-linux-arm64.tar.gz"
      sha256 "a475b0d20483daebfc957c2f3d92d698957970343033ed72e3b163dd1dda0b4f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.93/agent-xcode-0.1.93-linux-x86_64.tar.gz"
      sha256 "db7303837cf87439054d024b9754ad354e033103c2d9436a9c3e4e0f31c538fb"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
