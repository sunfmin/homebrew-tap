class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.21"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.21/agent-cli-0.1.21-macos-universal.tar.gz"
    sha256 "36a9177e6eaca5669686912ab77e70e7387dc5e36d6e656d5908aa3ea7370d9b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.21/agent-cli-0.1.21-linux-arm64.tar.gz"
      sha256 "ac7dbca2ee17f610c3b069160119d696e1eaf1e73af4dc4a725a0d72ca8ec1fe"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.21/agent-cli-0.1.21-linux-x86_64.tar.gz"
      sha256 "2dac00b77028415f8f83726baec7ca84984ddebca0bc1a5ad96e9ab81df4b6d5"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
