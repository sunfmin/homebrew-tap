class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.66"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.66/agent-cli-0.1.66-macos-universal.tar.gz"
    sha256 "b8c9c365a9954a368d2f8e4128d6b1101633201de2f3a90ee3effc635de49cf0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.66/agent-cli-0.1.66-linux-arm64.tar.gz"
      sha256 "3bf98da9c919e355a2d21d69f7dbe8fe7dffa4918834554503656c5b99779b9c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.66/agent-cli-0.1.66-linux-x86_64.tar.gz"
      sha256 "c1bda2f3d7da4910d7a506cab4f74a1cb94958a33806b5ad68f864e0c4cc3601"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
