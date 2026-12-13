class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.90"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.90/agent-cli-0.1.90-macos-universal.tar.gz"
    sha256 "fed324734ffae45e2b9e0dbde83be70e4893a88ea3b412609f90ecc8e085d867"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.90/agent-cli-0.1.90-linux-arm64.tar.gz"
      sha256 "5301879833c7a59ae63507776cc125a5cbd527cecccf4c58e9d0c98bceb39d53"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.90/agent-cli-0.1.90-linux-x86_64.tar.gz"
      sha256 "63fcf2d902152b0551ed549289c2cffc83372737ceda96ad172662602fe1d16d"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
