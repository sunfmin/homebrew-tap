class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.44"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.44/agent-cli-0.1.44-macos-universal.tar.gz"
    sha256 "0eb34014aa74eafd8dbc836414ed62a15175ff215fff929dc45d5a0c7ab294a2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.44/agent-cli-0.1.44-linux-arm64.tar.gz"
      sha256 "a6e47fccfcb6fd6ffefb7839c0e934e123777b65b7ad3c97403cc3f10d6e8b7d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.44/agent-cli-0.1.44-linux-x86_64.tar.gz"
      sha256 "7aba05e056becf15a64e23b7def8ba8ed2eb784c1921e0f4d1a22a2d759bcb0a"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
