class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.40"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.40/agent-cli-0.1.40-macos-universal.tar.gz"
    sha256 "ddb954e143c007184ec6febf50f6b2624b7dfb666d5ec3b388b4bcd4f86fc76a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.40/agent-cli-0.1.40-linux-arm64.tar.gz"
      sha256 "64afa285487992848ab04124513af832d50ba21c473c56dbd0ac65a1eb2ee3c5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.40/agent-cli-0.1.40-linux-x86_64.tar.gz"
      sha256 "f088ce2c61179acf238fc7d194d9b66b4b8cd78e7a242ebea28a6ab89499f1a2"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
