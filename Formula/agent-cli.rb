class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.86"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.86/agent-cli-0.1.86-macos-universal.tar.gz"
    sha256 "20bbe942ee70038ec15a5d94418a6f57ed3f5db33676932d40bd174f0abbf379"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.86/agent-cli-0.1.86-linux-arm64.tar.gz"
      sha256 "5ef4e03555603d89ea24609d0ab0129e1070f9155573f48c8f4405f0f8eaa187"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.86/agent-cli-0.1.86-linux-x86_64.tar.gz"
      sha256 "8c02af2afa4e16ffa5daa7b321a999777d4b2dfe640650b05a7d8396b51d4bbc"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
