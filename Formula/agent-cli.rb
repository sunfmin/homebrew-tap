class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.16"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.16/agent-cli-0.1.16-macos-universal.tar.gz"
    sha256 "d773409348ebecb4ae8b6d92e92ff65ae290abf9affcfd985a0a2754da6ae2d4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.16/agent-cli-0.1.16-linux-arm64.tar.gz"
      sha256 "6434a6b8b6d811792e557153838d8ad52b58149d38833237b5acfdf8d5d0bc85"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.16/agent-cli-0.1.16-linux-x86_64.tar.gz"
      sha256 "856be99ba21680d02c893d5aeb0b4ea1e7437d8e909705960605e7c9326e0d6e"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
