class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.58"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.58/agent-xcode-0.1.58-macos-universal.tar.gz"
    sha256 "6a532ac9fc013e288ade252ed7c0d361a0864eceb18eb8cf0620325198215d28"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.58/agent-xcode-0.1.58-linux-arm64.tar.gz"
      sha256 "23b09214ca664b7be49b84622532187cf33769dd68219959b427f2ee50adc800"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.58/agent-xcode-0.1.58-linux-x86_64.tar.gz"
      sha256 "5047918fbc95be03749f941535ea3a4c14cec0625b9e39c848972b2335ef8c57"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
