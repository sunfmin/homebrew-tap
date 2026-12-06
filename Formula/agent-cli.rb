class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.45"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.45/agent-cli-0.1.45-macos-universal.tar.gz"
    sha256 "eac91d010fee8924a0b38200497aca2e2cf57abd55d80d9c0fc53f8d0d1c3942"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.45/agent-cli-0.1.45-linux-arm64.tar.gz"
      sha256 "e7dc876348aaf8fa60376025126ba6826ce8b7aa6654d81ceead9c3c65aae1d5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.45/agent-cli-0.1.45-linux-x86_64.tar.gz"
      sha256 "bd78e7ea51ec376b5641720a4c148e9912ead6ffda38787fe86e80d49a866ef4"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
