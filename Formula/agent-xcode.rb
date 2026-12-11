class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.86"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.86/agent-xcode-0.1.86-macos-universal.tar.gz"
    sha256 "2a09271707d17cde2b228816e67f52e61bc51c1604a7493e611baadbcc017a0f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.86/agent-xcode-0.1.86-linux-arm64.tar.gz"
      sha256 "4518ffa03e32801fcec4fea31a427222c3be04e325ea8dc3f40a27f59f45e7c1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.86/agent-xcode-0.1.86-linux-x86_64.tar.gz"
      sha256 "24d67a56a21c82ba3ff7102b1d944cd94ec355be7c899d667b8916ebdead98c7"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
