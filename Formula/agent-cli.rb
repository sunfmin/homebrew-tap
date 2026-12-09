class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.74"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.74/agent-cli-0.1.74-macos-universal.tar.gz"
    sha256 "c221a8619c864bc35d6c955fb3d2480c4568d5fa84d53389cffc44478d1da089"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.74/agent-cli-0.1.74-linux-arm64.tar.gz"
      sha256 "9d02b609df65f1da379d1b0fd0261b13cab423c7a78f4fa82cab58211f58a9ce"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.74/agent-cli-0.1.74-linux-x86_64.tar.gz"
      sha256 "7a8aa93b7cd4fc061a5e4f6bd85e6613b6cf473c5686c848fd9964c86f213498"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
