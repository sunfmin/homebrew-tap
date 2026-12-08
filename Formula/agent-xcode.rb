class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.71"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.71/agent-xcode-0.1.71-macos-universal.tar.gz"
    sha256 "c1bcaa1e64820d4b9a25d63032dc082c1dc767128c58f2942b80182dd04e2c33"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.71/agent-xcode-0.1.71-linux-arm64.tar.gz"
      sha256 "1e77d85dd854b7523b9aeb083fb16fc0cdd65bc2731fb5728e5f73ba639633e3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.71/agent-xcode-0.1.71-linux-x86_64.tar.gz"
      sha256 "1620c2db9c6b1c071136246a44e076ac9b4514472dfc1066a2341300c838e04d"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
