class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.95"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.95/agent-xcode-0.1.95-macos-universal.tar.gz"
    sha256 "3d438afd890ca3e73fabd5dee73145f9a10e705f6ef1d2c4727cc9a4cfce63ea"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.95/agent-xcode-0.1.95-linux-arm64.tar.gz"
      sha256 "3352d1e7641d219eec5f790d20623aac15b4fc64468c6ccb01a312ea187a490a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.95/agent-xcode-0.1.95-linux-x86_64.tar.gz"
      sha256 "a88c896ff80832f6bff03ca1360dc8bc0ec6abbab9d8478224533d4834ec220b"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
