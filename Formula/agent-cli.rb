class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.50"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.50/agent-cli-0.1.50-macos-universal.tar.gz"
    sha256 "ad0e59c28f1c99845f2f89cc440266f068ed6705cd8ebd0c9ba33c2a964f7ac8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.50/agent-cli-0.1.50-linux-arm64.tar.gz"
      sha256 "5558612d6cd3c755365e3c2b6da988d9001d99d559cc708d0e1e711592e34f6a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.50/agent-cli-0.1.50-linux-x86_64.tar.gz"
      sha256 "a7d1690676da403620f8101ff9908d89088655a8dcee992f39a48052b33622b0"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
