class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.83"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.83/agent-cli-0.1.83-macos-universal.tar.gz"
    sha256 "f329fd49978184445cc81f03bee443d512aeadb64cdf48cff0d8c3b899927025"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.83/agent-cli-0.1.83-linux-arm64.tar.gz"
      sha256 "feb7ca34c704e8104f9856db7bdc96ae57eaf39df7eadafcaa8f9997ae7a167a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.83/agent-cli-0.1.83-linux-x86_64.tar.gz"
      sha256 "0502393c88fbdbbfc281507cc9f0877236b7f6d04761e948b00c116c63c87c6b"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
