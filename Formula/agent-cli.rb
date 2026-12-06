class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.30"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.30/agent-cli-0.1.30-macos-universal.tar.gz"
    sha256 "28ef7b3b67709cf03d7a0628967905e8b510afb23ea593e7449c43dcc6f40ec2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.30/agent-cli-0.1.30-linux-arm64.tar.gz"
      sha256 "b4d8d2ea7dc51764a0a7bd100339b6b1b2c66a5a8e6f3941c0811d7620322f5c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.30/agent-cli-0.1.30-linux-x86_64.tar.gz"
      sha256 "f6fef0724471256f01c94a501a461a33b5d388ad55feaa124f9be9d741c7a496"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
