class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.3"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.3/agent-cli-0.1.3-macos-universal.tar.gz"
    sha256 "58ef2611516185b0e63fda45dd3826f114cef263c7359952437a42829a74157b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.3/agent-cli-0.1.3-linux-arm64.tar.gz"
      sha256 "f8433ddad2e1ac789d923958e144381f5c374f5c344d97eacfe402db6f3de351"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.3/agent-cli-0.1.3-linux-x86_64.tar.gz"
      sha256 "42fc8a3832e1ce4de80cc7947d3ac4d9a6c80c12ef741ca5639ca51def71d49e"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
