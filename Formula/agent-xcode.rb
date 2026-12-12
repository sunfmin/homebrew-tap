class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.90"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.90/agent-xcode-0.1.90-macos-universal.tar.gz"
    sha256 "af63ef9fd22722029f4125180dfe873f8621f332a02aff22f695a6908210dc5e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.90/agent-xcode-0.1.90-linux-arm64.tar.gz"
      sha256 "20e949c5a2313d785d41bef83a04548718e6e674ed1d2b332f1614457a185302"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.90/agent-xcode-0.1.90-linux-x86_64.tar.gz"
      sha256 "0a4f127cdb9b6e3e5a35974031d689272d8a4167ffdce12749ffaf51ff40e01d"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
