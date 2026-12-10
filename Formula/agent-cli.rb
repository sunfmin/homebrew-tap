class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.78"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.78/agent-cli-0.1.78-macos-universal.tar.gz"
    sha256 "9b986c27951919315bb69ac363b2129e185fa26988b22f98dc802a531a516cdd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.78/agent-cli-0.1.78-linux-arm64.tar.gz"
      sha256 "5f94327b68a468ee52a5c6fa462ff705d50040c2203d748989b839136c3780a1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.78/agent-cli-0.1.78-linux-x86_64.tar.gz"
      sha256 "789cfa93c7c5dce548a96d92470d3d20640c613a964cb8df577fb0163d24a75f"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
