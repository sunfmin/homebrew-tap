class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.43"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.43/agent-xcode-0.1.43-macos-universal.tar.gz"
    sha256 "43ac8014f27168a735516646d8b748c89e9c1dd8164c8534a3e337dda1c38e55"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.43/agent-xcode-0.1.43-linux-arm64.tar.gz"
      sha256 "2fa0446d3b276fa568e0ae39b2d9c4c570e5670df5a421354786bf27513df9cb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.43/agent-xcode-0.1.43-linux-x86_64.tar.gz"
      sha256 "dfa4d891abd9e036071c5098646388b404ac522ebc266358678c8063c0bdb8b3"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
