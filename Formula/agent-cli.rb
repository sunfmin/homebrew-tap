class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.31"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.31/agent-cli-0.1.31-macos-universal.tar.gz"
    sha256 "078b551ac9a1af7867a426a075ababa4fb34083f5ac4117932f49bc13e33a6e2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.31/agent-cli-0.1.31-linux-arm64.tar.gz"
      sha256 "8057269839e85d248e2e5899620be9fab42eb8e0bdbae3b4e5793939dab61493"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.31/agent-cli-0.1.31-linux-x86_64.tar.gz"
      sha256 "0cefd09e74306303349c36adfc2335b01a0cd12ee0f39564d7270f5f25114119"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
