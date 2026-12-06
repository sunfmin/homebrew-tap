class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.43"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.43/agent-cli-0.1.43-macos-universal.tar.gz"
    sha256 "ff66bc269ba2b685a9574f328d42b8384ab83ef1fc710f9c26051ea33adecd68"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.43/agent-cli-0.1.43-linux-arm64.tar.gz"
      sha256 "79714b1f3b91d2e704aac9102b44cd3d96757b35a4bd7ef397a3102bbd6727b0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.43/agent-cli-0.1.43-linux-x86_64.tar.gz"
      sha256 "0f791ffe0a779e8c54f90115ff698b5500303db331924e1a6ff1ff8f61e48720"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
