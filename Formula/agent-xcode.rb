class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.24"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.24/agent-xcode-0.1.24-macos-universal.tar.gz"
    sha256 "6a7a27049ca7d8afe2ded9f112387b11ebd49d03ac700f3d45d82c66f0238b4c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.24/agent-xcode-0.1.24-linux-arm64.tar.gz"
      sha256 "b081eefba5e5e6c486355c7487524d8c4d9d438026c60a26f1c0f1aa12e52b9e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.24/agent-xcode-0.1.24-linux-x86_64.tar.gz"
      sha256 "2a9c791cfa4aa4b757e3fe8cce254b4cdcf920654fdb821eb7927b8740e5222c"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
