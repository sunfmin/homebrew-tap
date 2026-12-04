class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.14"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.14/agent-cli-0.1.14-macos-universal.tar.gz"
    sha256 "d5fdb44209fdb25a1bcfd6cdc0b0ccfa2f416e9817f0bde341aa11333dc69af1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.14/agent-cli-0.1.14-linux-arm64.tar.gz"
      sha256 "d48a43ab83de1054cb00f241563fcf3bbcf3e4edbb21b7a69279b07226eba4d8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.14/agent-cli-0.1.14-linux-x86_64.tar.gz"
      sha256 "d26f3b817e62d86c44c31bf31feccf127a6e14738f717183cc088b5fba514290"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
