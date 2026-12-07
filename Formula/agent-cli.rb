class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.54"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.54/agent-cli-0.1.54-macos-universal.tar.gz"
    sha256 "6007148610aebffab004c2278229f8f1b47155f470dbf0db54d68eefbdfa1b30"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.54/agent-cli-0.1.54-linux-arm64.tar.gz"
      sha256 "be45e4ca0bccfb4fd1378592b9541861f73424c3e8510213daff89b1cca5ebcf"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.54/agent-cli-0.1.54-linux-x86_64.tar.gz"
      sha256 "22871ab65307b2875f3de77e72c3a998f5728e84c4d4af7f1d199e4844e3a699"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
