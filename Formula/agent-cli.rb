class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.18"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.18/agent-cli-0.1.18-macos-universal.tar.gz"
    sha256 "abb48df1add8a1ba32ed1e95f9edbb38d16f7de4b134e2d1fe76c53f48d76fe9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.18/agent-cli-0.1.18-linux-arm64.tar.gz"
      sha256 "a9685429d73090504b941a63cf8480da0db394beb0aaaa0e6a359b0d4fdd3426"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.18/agent-cli-0.1.18-linux-x86_64.tar.gz"
      sha256 "d2592cb5650c284c4b50d48bd74919548af9c4e0730d90fded9cba27656ed198"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
