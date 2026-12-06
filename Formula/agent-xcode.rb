class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.41"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.41/agent-xcode-0.1.41-macos-universal.tar.gz"
    sha256 "e70a8b29a42d0f8c0328844091964fcc1cc28ca6cf1e0cda9864fd6666f50a44"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.41/agent-xcode-0.1.41-linux-arm64.tar.gz"
      sha256 "174daf9969a392d38784b50842f9909534437725c8d19c28c5b5057b051122ca"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.41/agent-xcode-0.1.41-linux-x86_64.tar.gz"
      sha256 "ffa3f6f98bf8782dd4516a698025a12ade50063d09e9766ac63e4417a3e42c9c"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
