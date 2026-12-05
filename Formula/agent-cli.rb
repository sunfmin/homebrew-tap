class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.27"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.27/agent-cli-0.1.27-macos-universal.tar.gz"
    sha256 "a32f953fdb1e0c9f6edc94d07b649fa5b84efd40a969239236b97a9bb219df59"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.27/agent-cli-0.1.27-linux-arm64.tar.gz"
      sha256 "965e894db64bea72b9c21c6f8591c529b079ad52d20e0b038696a360294009e3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.27/agent-cli-0.1.27-linux-x86_64.tar.gz"
      sha256 "8072ab380db935e1a0d3c96b46435e04d5a83e3948d1578b9d356b7b0aeb9b43"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
