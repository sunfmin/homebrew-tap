class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.32"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.32/agent-cli-0.1.32-macos-universal.tar.gz"
    sha256 "8dae70d3ad24bf234c058d933e3d103b678ec64d9f1022ab4faa5b2c298f5fbc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.32/agent-cli-0.1.32-linux-arm64.tar.gz"
      sha256 "6d929c37a6dfba6f52483cedfd562588c8a7f3f2a22956dec4253641ddb320d2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.32/agent-cli-0.1.32-linux-x86_64.tar.gz"
      sha256 "84837325876fbe26651d614e444aa7196716469a5a3df00cf8ca491a2aa07b99"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
