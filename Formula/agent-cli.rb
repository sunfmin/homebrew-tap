class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.79"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.79/agent-cli-0.1.79-macos-universal.tar.gz"
    sha256 "d676e6935a2c10938948411f869f9b2724d6c5ab1b2345d4933099437854a799"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.79/agent-cli-0.1.79-linux-arm64.tar.gz"
      sha256 "3efa2a7d7f8962934c29333ee9534f253c31acbd8c43b6361ec0e3f20d7ff765"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.79/agent-cli-0.1.79-linux-x86_64.tar.gz"
      sha256 "8456da2d456f9e08e2f5bfd8465f2563ec3e05ca24c44e34a94dca538cadb363"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
