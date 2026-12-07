class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.52"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.52/agent-cli-0.1.52-macos-universal.tar.gz"
    sha256 "3179d807244412322c619b7e2bc507d6e1be634fe24e542cf3d0fa44de808665"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.52/agent-cli-0.1.52-linux-arm64.tar.gz"
      sha256 "4888f3b358f6550c27b00567811d08fa8487c8b3d017ad27ffcf625ea8c02ae3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.52/agent-cli-0.1.52-linux-x86_64.tar.gz"
      sha256 "034ddc5adccb6a060a89baf41313a921430c309c478913e0cb47f69a87d1472d"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
