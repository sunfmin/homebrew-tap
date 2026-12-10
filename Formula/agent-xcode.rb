class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.80"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.80/agent-xcode-0.1.80-macos-universal.tar.gz"
    sha256 "edc99585fa50964131fdfd3c49f544875cea1ed935ede1ba199b0cdf4a087816"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.80/agent-xcode-0.1.80-linux-arm64.tar.gz"
      sha256 "10550cc45aa235e789d3706236a7516738bb6b75a7ec234bdbaf3925a6466fc0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.80/agent-xcode-0.1.80-linux-x86_64.tar.gz"
      sha256 "c74561964c62e633a0f68ed7b4a0cdf5ccb2aa12984b6157ed4bf3b9f27b3406"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
