class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.74"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.74/agent-xcode-0.1.74-macos-universal.tar.gz"
    sha256 "39bcd97611ec9f082db1a4ba0cbe1764ed10f867c9bde34a45868d936c421a32"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.74/agent-xcode-0.1.74-linux-arm64.tar.gz"
      sha256 "734f45c47867d89c3d9152ba8fc1aa42ffa2c2479926889633e0384117ae1b8d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.74/agent-xcode-0.1.74-linux-x86_64.tar.gz"
      sha256 "21a32690f0c1cfe6a5a9fb0eeb775ccc664b3cd3d94fb1b0b2c8a1b0619c92f6"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
