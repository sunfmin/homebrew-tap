class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.59"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.59/agent-xcode-0.1.59-macos-universal.tar.gz"
    sha256 "9df838b16351c3fbf6befdb83e7a30ce22b386495e25f13b230b12eac3d60093"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.59/agent-xcode-0.1.59-linux-arm64.tar.gz"
      sha256 "d6ca3e19db704c701416cbd905da14be01d678336c4a5e3c6041ac45352c743e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.59/agent-xcode-0.1.59-linux-x86_64.tar.gz"
      sha256 "f203106f64fc6697393a6375ed8bc2ad319180420a230038f58ef230fcf16c6b"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
