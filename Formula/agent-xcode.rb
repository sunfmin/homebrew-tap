class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.36"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.36/agent-xcode-0.1.36-macos-universal.tar.gz"
    sha256 "b90e3cc2a0bfe77bcace62efb0d8b52016190250c74d41527b51fbebf69c5cf5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.36/agent-xcode-0.1.36-linux-arm64.tar.gz"
      sha256 "0c0ba3b04127596996fb57a3d3916dca47366e9583190ff983aa9685fbae2be9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.36/agent-xcode-0.1.36-linux-x86_64.tar.gz"
      sha256 "1049833e80b4997925535170132300a2ff5e2d321201aed08f7f0b36d723f814"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
