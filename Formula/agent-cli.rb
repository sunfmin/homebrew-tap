class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.5"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.5/agent-cli-0.1.5-macos-universal.tar.gz"
    sha256 "b92e9b0b4abcd4cc4f7476aaf1a06d1acb9f0810ddeaef8aa02b35333a21a049"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.5/agent-cli-0.1.5-linux-arm64.tar.gz"
      sha256 "101e3b8cb3414970a9d17e416433e88ab9260ec753bd99c6c4a421348145ce05"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.5/agent-cli-0.1.5-linux-x86_64.tar.gz"
      sha256 "06a240e1603d4c9d7395dfcb8a0e5784ad9df3f9263c50ed7443009d15334f75"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
