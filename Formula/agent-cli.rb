class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.28"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.28/agent-cli-0.1.28-macos-universal.tar.gz"
    sha256 "ccbf32a26b71066d5a244f14dafceec53e2933462bde86f17fd95a6bdea5c6c3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.28/agent-cli-0.1.28-linux-arm64.tar.gz"
      sha256 "f5d3c7721e32713a3aa81f2518b68e10a4771d1db59a35f42550a6f87ba3abbc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.28/agent-cli-0.1.28-linux-x86_64.tar.gz"
      sha256 "ad40bbe9ce4f7b4279b6a0d63ab8a67a303bee4fefafdd14f955ed17841385cd"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
