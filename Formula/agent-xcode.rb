class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.34"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.34/agent-xcode-0.1.34-macos-universal.tar.gz"
    sha256 "675b037b0a9241cdae767d63d5febace49b6c3ac887af6222f98b28965f3769b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.34/agent-xcode-0.1.34-linux-arm64.tar.gz"
      sha256 "ae00d5abef51bf9a063f359fbb60f904cc17c29afb4641c84daafec46c2a71cc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.34/agent-xcode-0.1.34-linux-x86_64.tar.gz"
      sha256 "3d0659317ca696755c3fe9ca41ca4bd9074daa83ab95363461bf0238b4eb2518"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
