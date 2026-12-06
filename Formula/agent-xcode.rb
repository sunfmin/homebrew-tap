class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.26"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.26/agent-xcode-0.1.26-macos-universal.tar.gz"
    sha256 "e4e5b62544eaa02b13e7900827daa1b9186f7668e08180557d1b32864d72484a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.26/agent-xcode-0.1.26-linux-arm64.tar.gz"
      sha256 "39a34213334c1ba36e7cee7a459185204ac7a68ec707b883936546dca0cab3d2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.26/agent-xcode-0.1.26-linux-x86_64.tar.gz"
      sha256 "1da442bfd48d527f9e2a794b67cc6bc42b9605725f1a34fba4d578a2ebd8367a"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
