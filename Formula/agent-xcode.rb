class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.22"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.22/agent-xcode-0.1.22-macos-universal.tar.gz"
    sha256 "290231db2ed7a53da8216bd1e391c0c460b9e2b9335869ab63c240a0a503645a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.22/agent-xcode-0.1.22-linux-arm64.tar.gz"
      sha256 "43e005493fe3a921088475db5e3f24e4df1d5016488ae6f8e456cbf0bcdd36a2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.22/agent-xcode-0.1.22-linux-x86_64.tar.gz"
      sha256 "6526233a2f62adf9092e1ca75675c1f1547e67a385fb3cbf0afe0c68fb404865"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
