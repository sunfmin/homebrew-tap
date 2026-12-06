class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.35"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.35/agent-xcode-0.1.35-macos-universal.tar.gz"
    sha256 "b76e83a80acc1d82c46e92f8f4ba8fec264ef594c30a34a5c1b135a50624eac5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.35/agent-xcode-0.1.35-linux-arm64.tar.gz"
      sha256 "e346bbc9774360a8275967d98bb184cd32ee5951aa32a9c4a865e65e73b2baec"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.35/agent-xcode-0.1.35-linux-x86_64.tar.gz"
      sha256 "dbc52dc25a5889fb1ab7b7f7f589c1086b27235f6f7bc092e92004d4a841d181"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
