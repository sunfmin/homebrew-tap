class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.34"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.34/agent-cli-0.1.34-macos-universal.tar.gz"
    sha256 "bf3fc76ec4a581bd16a4a8e281033e9a8998a384159a1ddb028f20e6c4efe954"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.34/agent-cli-0.1.34-linux-arm64.tar.gz"
      sha256 "9df4ff286f5d04b36b7ee69f75e5d110d48ec8ce4a8f94592c59ff25f0cf87a1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.34/agent-cli-0.1.34-linux-x86_64.tar.gz"
      sha256 "e73275a422ad0219b0056a62f8c6cf4240f85eaa90922d4237f0b7837a13525e"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
