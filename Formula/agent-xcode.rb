class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.53"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.53/agent-xcode-0.1.53-macos-universal.tar.gz"
    sha256 "e9714681f275302b9e71bc595859b3d449fabc7bda078699bb46c6d6ac0a6270"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.53/agent-xcode-0.1.53-linux-arm64.tar.gz"
      sha256 "2efbcd7148df933181484ffc173c9218fd0be9f1fcd63882168fa8dc3d8cb295"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.53/agent-xcode-0.1.53-linux-x86_64.tar.gz"
      sha256 "00e531566ec6f023b25bf7aeb3dfda4e7b44ba4005e8f3825e65c603f2e4bad9"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
