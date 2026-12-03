class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.1"
  license "MIT"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.1/agent-cli-0.1.1-macos-universal.tar.gz"
    sha256 "26b34b8b4bd7b475b294a9ac026b0265d6640a2750565bc583366985b7cd3031"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.1/agent-cli-0.1.1-linux-arm64.tar.gz"
      sha256 "57b09e33b95e96d79a117c42235dcfa0e5b0a2477813f567846884a486b950ed"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.1/agent-cli-0.1.1-linux-x86_64.tar.gz"
      sha256 "1eaa9d8e3bc43894ca05bbefbfcdfe7472c2ca73053d3170af0ed9a28d28c81b"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
