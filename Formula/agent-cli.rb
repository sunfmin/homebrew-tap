class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.33"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.33/agent-cli-0.1.33-macos-universal.tar.gz"
    sha256 "13fbc70d488a65e3a97c046b65b55bb23dae80475e3578c7d391a244ec4f4444"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.33/agent-cli-0.1.33-linux-arm64.tar.gz"
      sha256 "fe3fc0467bee3b5cb57002e95ca85821795a982281f90ee331785ed2849e01ff"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.33/agent-cli-0.1.33-linux-x86_64.tar.gz"
      sha256 "9933d7b542804120bbe77a8347271d1abc50ebe12bc39e6126c21022b85815b7"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
