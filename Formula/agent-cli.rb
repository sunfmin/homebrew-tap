class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.35"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.35/agent-cli-0.1.35-macos-universal.tar.gz"
    sha256 "6cb0e57dd624676c24da6de5af35082ed1c4af6f69e41117b1fcc5bed45aa18c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.35/agent-cli-0.1.35-linux-arm64.tar.gz"
      sha256 "d23f1c82b272eeb40daaa029f2a212d8f0f23e70930ecd4f53ef4997a2c23430"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.35/agent-cli-0.1.35-linux-x86_64.tar.gz"
      sha256 "2f68007fd44a95a4fa185276efc3cf27fa4546ac73423e9dc01904426e783d13"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
