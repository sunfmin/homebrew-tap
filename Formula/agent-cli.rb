class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.88"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.88/agent-cli-0.1.88-macos-universal.tar.gz"
    sha256 "5ab796d7648c39f501e67154d39e3dca6167c4db7273522245bedd1da80aba57"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.88/agent-cli-0.1.88-linux-arm64.tar.gz"
      sha256 "31769a4bf631f3eeaa6026cb56b35fb9c0f6a9bcc82e3e2bbe63f68a6383f436"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.88/agent-cli-0.1.88-linux-x86_64.tar.gz"
      sha256 "840e0f71e10c57f9b6a0c78c357000afe460827b6befedd9a7b1383f6bbc5d29"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
