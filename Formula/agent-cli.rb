class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.84"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.84/agent-cli-0.1.84-macos-universal.tar.gz"
    sha256 "a058d529a459f050c01caacdd8ff55852cc0f5b3c0ca2cc8a21778cae46b69bc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.84/agent-cli-0.1.84-linux-arm64.tar.gz"
      sha256 "098738979471d2cad4f2d06c23111fac77b4d6c4873fbc0d78b3884a41e81938"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.84/agent-cli-0.1.84-linux-x86_64.tar.gz"
      sha256 "d7299332b9651f2acdca6d686050cd6f34b34f280a6b5298fb9ee21e91bc40b0"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
