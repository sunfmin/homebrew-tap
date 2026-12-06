class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.44"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.44/agent-xcode-0.1.44-macos-universal.tar.gz"
    sha256 "5fd7779343bbdf9012d4266659c4ccd3ba3f3c62cea3418c0c171062bed618c1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.44/agent-xcode-0.1.44-linux-arm64.tar.gz"
      sha256 "22da6dadc495b8381ca328f1a8e40949b8d0d3c164fe1838fa670145ccab57c7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.44/agent-xcode-0.1.44-linux-x86_64.tar.gz"
      sha256 "29c718fdbe813ae6ecaaba1871e45854ea0d9b7758486bff420eb2ed176c0d5a"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
