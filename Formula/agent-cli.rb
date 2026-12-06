class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.42"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.42/agent-cli-0.1.42-macos-universal.tar.gz"
    sha256 "8a4178e24454c4ce4402ec7d45dc881b71814b85b45846d4b032ea215d95ef7e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.42/agent-cli-0.1.42-linux-arm64.tar.gz"
      sha256 "cd2dee1a4a44aa53883f6fb79f98c3504ac456714c46e8a1b91952eed613b5ea"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.42/agent-cli-0.1.42-linux-x86_64.tar.gz"
      sha256 "5ead98a80e8886297f2aa9721843cc389c548f8fa46b806734d343d62001da93"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
