class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.62"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.62/agent-cli-0.1.62-macos-universal.tar.gz"
    sha256 "efb9252ac9737e70f88e6d95f161154f1756495adc7d88476553ded25018370f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.62/agent-cli-0.1.62-linux-arm64.tar.gz"
      sha256 "09ceca031e1f98a01c3896d34b2fa729a030a79cb9a7904a7587d12f4edc9d72"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.62/agent-cli-0.1.62-linux-x86_64.tar.gz"
      sha256 "722c90cb60ed3038754168273904a67a11efdfa74a7a6ab4119f99571ca5b7b8"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
