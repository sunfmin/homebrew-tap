class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.26"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.26/agent-cli-0.1.26-macos-universal.tar.gz"
    sha256 "6494a04e02113d4953149e6e5e433096f28aa44b1efd68e18ef629b28076b942"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.26/agent-cli-0.1.26-linux-arm64.tar.gz"
      sha256 "78967b998b84bf10d8b41b16907d3b6a2e8d3c6ad8372907f2d555504dbe0243"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.26/agent-cli-0.1.26-linux-x86_64.tar.gz"
      sha256 "60b5238c12c8cddde10f39f665419745bb266e3c322b91927c018966af531061"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
