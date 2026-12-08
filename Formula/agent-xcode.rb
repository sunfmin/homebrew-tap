class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.63"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.63/agent-xcode-0.1.63-macos-universal.tar.gz"
    sha256 "5705a54133a704800c4def1a35f634c7d16924c4e90021c1de58333dd5442c37"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.63/agent-xcode-0.1.63-linux-arm64.tar.gz"
      sha256 "b688e443eb8a8353e3141a1482323ab65d32986e498eebc4878b98b5396d47dc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.63/agent-xcode-0.1.63-linux-x86_64.tar.gz"
      sha256 "aaa22665aa30885da06ef5aa2bfe0f3341130152743521a6642b59a4733ad6f7"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
