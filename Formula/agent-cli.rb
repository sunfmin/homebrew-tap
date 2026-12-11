class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.81"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.81/agent-cli-0.1.81-macos-universal.tar.gz"
    sha256 "135252e9874b6939f5e46cb8fd565ff7a5515c9167f446566a265e41b078f5dd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.81/agent-cli-0.1.81-linux-arm64.tar.gz"
      sha256 "2fa9f521c541718a20ba2495d1d7ed08b42c4dffb13c950db2b89d5ecd758e02"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.81/agent-cli-0.1.81-linux-x86_64.tar.gz"
      sha256 "47420bf40d42d9eee1e1c893002fa5b4bca6fbb8f6f164886a0a77980457e238"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
