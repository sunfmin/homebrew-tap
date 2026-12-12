class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.89"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.89/agent-cli-0.1.89-macos-universal.tar.gz"
    sha256 "455b0fe0b1bc45f04d571be3262ddca2b0e3f6ebcbe70a9f00b7a77211b63ce2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.89/agent-cli-0.1.89-linux-arm64.tar.gz"
      sha256 "82d67d3532a4e817cd1fa2ec4e8d9f07b77966c0c6328f391cd3a724edb1ea4a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.89/agent-cli-0.1.89-linux-x86_64.tar.gz"
      sha256 "3c3571b911c60f0e5a537a8fe19139af66898cd6e0a76a5c49eecc93ae2e81cc"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
