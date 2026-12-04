class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.3"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.3/agent-xcode-0.1.3-macos-universal.tar.gz"
    sha256 "e489b8f8e2adee8d74023cf33c3e898335315991cfea59d9b335d5edfa71f06b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.3/agent-xcode-0.1.3-linux-arm64.tar.gz"
      sha256 "995c9abdbd0285f342479dee3064b30bf77205a7acd20d77603ddf62a18957a8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.3/agent-xcode-0.1.3-linux-x86_64.tar.gz"
      sha256 "19b52b3827e086d3eb42ee2694a8de3cf96f13b009420045e77f665692594c7d"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
