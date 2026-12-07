class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.55"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.55/agent-xcode-0.1.55-macos-universal.tar.gz"
    sha256 "4bf998686173a43b320ece1d4d696e4bfcfefcbf53111db578cd960770eb96d1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.55/agent-xcode-0.1.55-linux-arm64.tar.gz"
      sha256 "3a6fd72ba00e79e3990fef782ba21048582c3a9e499b9a53008a2fa39456f4a8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.55/agent-xcode-0.1.55-linux-x86_64.tar.gz"
      sha256 "e03de185427815dd78f936c205e8e5c82eb8b50b1bdf1dfd241095a61677534a"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
