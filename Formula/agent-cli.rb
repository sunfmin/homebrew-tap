class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.13"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.13/agent-cli-0.1.13-macos-universal.tar.gz"
    sha256 "4136cef0b677ecbe468e8c9f9971bce8bab0ce538f84e250d88ff42927278470"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.13/agent-cli-0.1.13-linux-arm64.tar.gz"
      sha256 "158c6b42910e5b59050ff54c07945c264134da9bbfacd29f58de614af600b9dd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.13/agent-cli-0.1.13-linux-x86_64.tar.gz"
      sha256 "3ec9d3b0e96d032566d650d9cb0d16b9a0e4c2109813a461dc9c0b46232467d9"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
