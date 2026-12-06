class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.31"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.31/agent-xcode-0.1.31-macos-universal.tar.gz"
    sha256 "f1dd4a76b63e3f4e4cb5710780db22f22aabdc3dae9baaaa99d93f8a8844719c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.31/agent-xcode-0.1.31-linux-arm64.tar.gz"
      sha256 "90692f5775ee89272644032f9b088e13b1248676d2e11748ed573f4c4e0bb6ac"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.31/agent-xcode-0.1.31-linux-x86_64.tar.gz"
      sha256 "8535301125796946e3e89a173d3f0ae1ed9275dc86ce2a423eda1e90d8b62769"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
