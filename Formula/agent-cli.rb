class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.68"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.68/agent-cli-0.1.68-macos-universal.tar.gz"
    sha256 "8e094590b952d9d58c3eedd5184682da4d992892c9e4fe82a0e7800e8fa4e145"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.68/agent-cli-0.1.68-linux-arm64.tar.gz"
      sha256 "557bec927d87ab398e7c907ce0e8fdc0738ad1e886e4bb83e3e0c57b52ff30d1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.68/agent-cli-0.1.68-linux-x86_64.tar.gz"
      sha256 "e482dd41bec3e029ea50db00753384df11df5535f3009fa049a114eddd4bee82"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
