class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.14"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.14/agent-xcode-0.1.14-macos-universal.tar.gz"
    sha256 "eac11ba988b1cfd29a6f142f02970488499542439dedbeb8fc41c856e2f3e818"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.14/agent-xcode-0.1.14-linux-arm64.tar.gz"
      sha256 "02feb30405201e3d48bdb06ef172ea805d3a8517129e6c7a6e0e56377bf702e3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.14/agent-xcode-0.1.14-linux-x86_64.tar.gz"
      sha256 "e01770c6f396c0b905bda036b1184393f4ed874b03b32abf6039cebe89ea81e6"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
