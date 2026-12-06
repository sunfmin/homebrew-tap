class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.29"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.29/agent-cli-0.1.29-macos-universal.tar.gz"
    sha256 "50e8cadfb62af6c809d7e562568f0b7fbcf9ee31cf507c012c8a63a17ca292f6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.29/agent-cli-0.1.29-linux-arm64.tar.gz"
      sha256 "582cc7717249c4a9e13fde1bf8c7f36e057b9552dca66745642852a91c895a37"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.29/agent-cli-0.1.29-linux-x86_64.tar.gz"
      sha256 "9aad8fb469c476ca482c09580e74a6187321fa15ff603ac83efcdbcee13cf7e9"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
