class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.2"
  license "MIT"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.2/agent-cli-0.1.2-macos-universal.tar.gz"
    sha256 "955765f7550222ea78dd2b75a636526fefc6fa46a8143c6bef91ae790ceda024"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.2/agent-cli-0.1.2-linux-arm64.tar.gz"
      sha256 "b8d657cad074ecfd4828072b1383347428405d4347d40ba9905e5dd45a87c9cf"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.2/agent-cli-0.1.2-linux-x86_64.tar.gz"
      sha256 "154d63ab56c371a1978bf1432b8330fdc2f5f183bc14faadd679bfce23f382e7"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
