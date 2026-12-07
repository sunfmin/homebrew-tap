class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.56"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.56/agent-cli-0.1.56-macos-universal.tar.gz"
    sha256 "9e0cb185727432fd590612a097abc1a038cf67b74169bb72128af581aca92c4c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.56/agent-cli-0.1.56-linux-arm64.tar.gz"
      sha256 "41317f2f8f16b1c6167e952685e37a87bf70947caece9524fe3fb8da88c4734f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.56/agent-cli-0.1.56-linux-x86_64.tar.gz"
      sha256 "d2273eba7e0b5c854eb2cf5d3efae94aae78e7a0bcbc99cce687f944ef9405b5"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
