class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.70"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.70/agent-cli-0.1.70-macos-universal.tar.gz"
    sha256 "761e9dc2cf0258da7467995d4bf1f816885b6e7f12a8d60aca72408d05a765d0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.70/agent-cli-0.1.70-linux-arm64.tar.gz"
      sha256 "3a182293a7e81e111852013f3647185b4e5b495273b10224b21239cb696bd4f6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.70/agent-cli-0.1.70-linux-x86_64.tar.gz"
      sha256 "a15d65e678c22116657708abc7c65553045dfc59a4b22bf6d41d85a424463034"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
