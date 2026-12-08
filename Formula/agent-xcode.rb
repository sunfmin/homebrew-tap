class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.67"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.67/agent-xcode-0.1.67-macos-universal.tar.gz"
    sha256 "1f8891d9124871957569cbb8aea4f878d69d7aec2ec584515db697e497f14947"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.67/agent-xcode-0.1.67-linux-arm64.tar.gz"
      sha256 "ed8e3134decd8fdfd95f45350dce8666eb99a5d1dd8742bf8c0682417fb012ad"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.67/agent-xcode-0.1.67-linux-x86_64.tar.gz"
      sha256 "11a8d687a268840799b85c8cf98d0b9ae0102560992545f4cae35860a8aadbb2"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
