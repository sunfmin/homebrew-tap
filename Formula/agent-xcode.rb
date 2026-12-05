class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.15"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.15/agent-xcode-0.1.15-macos-universal.tar.gz"
    sha256 "1f1a826346570a36478b1a9f86a9de772b0d3aaa2ad13cab00697c55d31b9829"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.15/agent-xcode-0.1.15-linux-arm64.tar.gz"
      sha256 "4b53990e6fafea25ae654720be03827792bd50e786f7faa8464df4d91618cb41"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.15/agent-xcode-0.1.15-linux-x86_64.tar.gz"
      sha256 "05e74be5ae05e7187efa1d12e9ea770faa31cdb33b1572b247615710883a725d"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
