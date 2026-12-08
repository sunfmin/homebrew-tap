class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.64"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.64/agent-xcode-0.1.64-macos-universal.tar.gz"
    sha256 "77242851fac84000517d15ce38f09955781359cb026a446f8872beb912aa0f08"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.64/agent-xcode-0.1.64-linux-arm64.tar.gz"
      sha256 "3d62804fecfc19324d3cd40c25b7b94d8db5454af329683fe4ca41b30cc339c1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.64/agent-xcode-0.1.64-linux-x86_64.tar.gz"
      sha256 "c5a24e1ab8f00b024464947deea864f681197a1e67f3ae08fa791aeccb3f1022"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
