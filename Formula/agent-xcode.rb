class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.89"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.89/agent-xcode-0.1.89-macos-universal.tar.gz"
    sha256 "808fd87dac3fa7e53c2541024b6ecb64a36eeecb3bf1714b5763feca74a8ee22"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.89/agent-xcode-0.1.89-linux-arm64.tar.gz"
      sha256 "435d00edbc8e42d2e9873225480ab32b9bb0c15252ae6601a5c32d8d701ee92b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.89/agent-xcode-0.1.89-linux-x86_64.tar.gz"
      sha256 "a328a3d06d5f9e1f5f7ea4297e13c0371dc1cb346384326405177238e6f3b279"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
