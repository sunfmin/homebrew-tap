class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.10"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.10/agent-cli-0.1.10-macos-universal.tar.gz"
    sha256 "832ff19b8305c207821b37f84a868d5c635e875b91d25f7b4dab127af1df8028"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.10/agent-cli-0.1.10-linux-arm64.tar.gz"
      sha256 "f254f69da61687ea5429a2b2d0ae24a54af9050608a7aa03a07fb793b5ab32ac"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.10/agent-cli-0.1.10-linux-x86_64.tar.gz"
      sha256 "2c361177243d23ec4f272a9caa0e233ebd30da79a9809ac02657cac984b24798"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
