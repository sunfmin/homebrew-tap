class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.4"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.4/agent-cli-0.1.4-macos-universal.tar.gz"
    sha256 "48d5718c97ad6b6e82c9f2cb7f3bbe1d444228ca676164b2b2190fafd2166da4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.4/agent-cli-0.1.4-linux-arm64.tar.gz"
      sha256 "0e8329a1ea1d6a635579bada7b0dd29432d9067966dc3cc28d0a1c9d73ab1c40"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.4/agent-cli-0.1.4-linux-x86_64.tar.gz"
      sha256 "29206fb20adf254581054838cf08379096cc9c91d72ed7149a758f0e2deb000a"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
