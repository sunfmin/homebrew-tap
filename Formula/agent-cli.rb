class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.20"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.20/agent-cli-0.1.20-macos-universal.tar.gz"
    sha256 "5e312fc19d70458d370583ad9795739d52eca6da4c84f8aa62012e7c4191e9a8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.20/agent-cli-0.1.20-linux-arm64.tar.gz"
      sha256 "2fbb11551492292a5a1ab1abcbe9e9641fc13fa2ed51fecd31ff170e39b36858"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.20/agent-cli-0.1.20-linux-x86_64.tar.gz"
      sha256 "243381520126306f79fd4e650452ea05ead3132e3fe3a1b6f9f781c8ef335c5c"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
