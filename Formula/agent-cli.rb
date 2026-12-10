class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.75"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.75/agent-cli-0.1.75-macos-universal.tar.gz"
    sha256 "1a76a22729f17500160d6f51303a21e1b99b5241c0eef08548d334b89f1f7371"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.75/agent-cli-0.1.75-linux-arm64.tar.gz"
      sha256 "1ce18b0be9082403b5fda2525df744715118bbe7c1cc9ad4ed2f0971f3b2f25a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.75/agent-cli-0.1.75-linux-x86_64.tar.gz"
      sha256 "a9af80e1829d9760ae40e1105547b7c83654143e75619497eaf0c996aa8f6547"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
