class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.17"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.17/agent-cli-0.1.17-macos-universal.tar.gz"
    sha256 "96b7c71d85dcc314b8924c698327d284aee3bdfb0eb2f07e923b356845238c4a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.17/agent-cli-0.1.17-linux-arm64.tar.gz"
      sha256 "a9e3043811c4097282e16a62e0521eb3b323160f777c64a77a298e4a2540d658"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.17/agent-cli-0.1.17-linux-x86_64.tar.gz"
      sha256 "407bcdce5bd1c1058da3c4c641e47003bbdfbc458123d181cfd3f5c998cf7be2"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
