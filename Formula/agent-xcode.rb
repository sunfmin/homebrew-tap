class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.79"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.79/agent-xcode-0.1.79-macos-universal.tar.gz"
    sha256 "4e963626d791b1ff9298db803d03c6f680967578734474d2943af0243dac120a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.79/agent-xcode-0.1.79-linux-arm64.tar.gz"
      sha256 "e87b943e38e5755ab7e934f7afc07baadfaa1babe77d5259d600dbe9cb327911"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.79/agent-xcode-0.1.79-linux-x86_64.tar.gz"
      sha256 "d69b3478c8fb2660f6381b3a4eef3579860d376289436907bc265b778f7ed1e0"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
