class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.4"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.4/agent-xcode-0.1.4-macos-universal.tar.gz"
    sha256 "791707c7e2a7819613da6a713af0d420d7387c84d7962cce3e595878e593f97f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.4/agent-xcode-0.1.4-linux-arm64.tar.gz"
      sha256 "541bd7eef904473f2ec27152faac7239a61d417c55cc11ef7c6dae10e00e97e9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.4/agent-xcode-0.1.4-linux-x86_64.tar.gz"
      sha256 "f6e06d2383bf189ce88ca896459eeb4aed24f00c49f0869ce097749e017ece87"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
