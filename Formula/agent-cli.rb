class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.37"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.37/agent-cli-0.1.37-macos-universal.tar.gz"
    sha256 "4da1884fc45336da460a98ea39d4e40e9c67121ae8fa3c1bdcb0359da52e5283"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.37/agent-cli-0.1.37-linux-arm64.tar.gz"
      sha256 "2a6d1268d73f2d5d08fd50579e2b05d188801e1a4bd4eb244ad6e365964b4839"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.37/agent-cli-0.1.37-linux-x86_64.tar.gz"
      sha256 "c4553d2f8a997fcf99be7b6184ab4a02aaafe6aeba19c2abf734bbab0eba61e0"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
