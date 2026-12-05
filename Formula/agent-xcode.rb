class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.10"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.10/agent-xcode-0.1.10-macos-universal.tar.gz"
    sha256 "5af95b9bd946c560e5cc7021413c48c46ca94c67600f4ef6bc090abf97d84f8c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.10/agent-xcode-0.1.10-linux-arm64.tar.gz"
      sha256 "55cc2e1deedfffca1e91c6299ee85c0cd330744c3c08a5d0088fa08734c85508"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.10/agent-xcode-0.1.10-linux-x86_64.tar.gz"
      sha256 "f2d85646846ec12d16751cd53cde2c93b89c675c09d1c62625f0be15e2c8e3db"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
