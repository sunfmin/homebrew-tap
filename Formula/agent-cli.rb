class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.7"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.7/agent-cli-0.1.7-macos-universal.tar.gz"
    sha256 "359f514bb5037a48f4693f105ecd7eff5f19e564f74368878989d2e55c8e81f3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.7/agent-cli-0.1.7-linux-arm64.tar.gz"
      sha256 "aea526d62d8b7c88b9873971f3b7f030d622dc03e2ad3de17c7cebfbc96abdbb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.7/agent-cli-0.1.7-linux-x86_64.tar.gz"
      sha256 "c6c9ac94412cfa9713a3dffcec7ca7cbdc15f29b6fb20e7ce41b9b453db37531"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
