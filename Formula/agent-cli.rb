class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.76"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.76/agent-cli-0.1.76-macos-universal.tar.gz"
    sha256 "2ec1fa354d5efae29980cb435222911bd279e52f3e8b85ead9fddeed9033b7c3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.76/agent-cli-0.1.76-linux-arm64.tar.gz"
      sha256 "5e33eb929570b65131e67723d52353bf58cf8fc1084f23e1891ee1c624258777"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.76/agent-cli-0.1.76-linux-x86_64.tar.gz"
      sha256 "57f5916e982cd440bb6abad4e28c0dcc62b261edbc38aa8efeeeeae1d151e59a"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
