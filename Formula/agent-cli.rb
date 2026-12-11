class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.80"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.80/agent-cli-0.1.80-macos-universal.tar.gz"
    sha256 "a12663a423d8462569f342f051cb1ccb90eb93a87d09e727c8229c56360f8a70"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.80/agent-cli-0.1.80-linux-arm64.tar.gz"
      sha256 "0b23dc2fccf3be0a61d0807f067f2fa89a6a384303235d3fb7359d3b489af10a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.80/agent-cli-0.1.80-linux-x86_64.tar.gz"
      sha256 "e08ecc2d2a85fcea53f640cfb6baf959c7ae69ad8cc1384fe202037b4324e7e6"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
