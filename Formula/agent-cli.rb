class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.69"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.69/agent-cli-0.1.69-macos-universal.tar.gz"
    sha256 "2b15ad47b92e30593288d8467601e0025890d78a04df69ff7b823af9f848ef4f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.69/agent-cli-0.1.69-linux-arm64.tar.gz"
      sha256 "429e38759b3d28f333c535898b2e65a973b969967ed3ebddbede8585f1102a19"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.69/agent-cli-0.1.69-linux-x86_64.tar.gz"
      sha256 "67c405a11f95fff291185a76371bf059699448415df11df22ceafe262f2dacb2"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
