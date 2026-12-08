class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.64"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.64/agent-cli-0.1.64-macos-universal.tar.gz"
    sha256 "0b7504100e6a734ffc0bf9c67b8e91b8c88a0ed6b0ae7cbfad90e0c4f488fb86"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.64/agent-cli-0.1.64-linux-arm64.tar.gz"
      sha256 "e9d6d83650788c77d000a5f68b63651ae48eac5b703851e22728ac85abdbab0d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.64/agent-cli-0.1.64-linux-x86_64.tar.gz"
      sha256 "3f9a01bf1a8424220bdf95d240764be437d048e131757d698c86abdef51bb038"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
