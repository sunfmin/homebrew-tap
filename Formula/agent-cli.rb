class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.91"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.91/agent-cli-0.1.91-macos-universal.tar.gz"
    sha256 "b1cd2ff4bfb0ea173e3fb4b2324ee09fffd7636b41de3486192690a1999f0caf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.91/agent-cli-0.1.91-linux-arm64.tar.gz"
      sha256 "3a22f68f354c4edca539848a0f10a72b8098b74005a035428909476cb6ce9655"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.91/agent-cli-0.1.91-linux-x86_64.tar.gz"
      sha256 "0cf9154f9e00c3d27a42400c3099b92585feeb23c159da948f7f42c5cf5e4609"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
