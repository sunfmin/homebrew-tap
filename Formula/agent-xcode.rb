class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.17"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.17/agent-xcode-0.1.17-macos-universal.tar.gz"
    sha256 "f5ed6c428b337902cf7b292f735d287ee97e5beef28a26303d0812fd327c3192"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.17/agent-xcode-0.1.17-linux-arm64.tar.gz"
      sha256 "88599f0ffdb58fc8c8e3c39a087d09fc72020f8ad3f76a9539182a0e4597299a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.17/agent-xcode-0.1.17-linux-x86_64.tar.gz"
      sha256 "5630f22136e3056e5a600dccda345ab1ada197aa63aa06091074b81723023c91"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
