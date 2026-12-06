class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.38"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.38/agent-cli-0.1.38-macos-universal.tar.gz"
    sha256 "8ec0e82c001e4b9ed11049e7b707f8d1a33954db1702511499da90ff605f4dfa"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.38/agent-cli-0.1.38-linux-arm64.tar.gz"
      sha256 "4704cc3b20c141a758ff09a73df9cd509e59161e1b7eff83912a063169900c75"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.38/agent-cli-0.1.38-linux-x86_64.tar.gz"
      sha256 "a4513b44296a33d98e2f40143a706f2b2ebab4a12f476eb0298efae39aa6da2e"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
