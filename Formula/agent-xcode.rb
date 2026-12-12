class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.91"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.91/agent-xcode-0.1.91-macos-universal.tar.gz"
    sha256 "b4968271a34f36786ce7ab0dad3a83dc84cb4879911bde4d65bc9ff4fea18fc1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.91/agent-xcode-0.1.91-linux-arm64.tar.gz"
      sha256 "0aada6fa4879f8c7457a6fcfe14935a80e064ac2e07e9183043c465fcfc8db88"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.91/agent-xcode-0.1.91-linux-x86_64.tar.gz"
      sha256 "bd25fbbce3259d5c622f0bc754d3c18a405216f45453b42620f2fc7fe26f3ee1"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
