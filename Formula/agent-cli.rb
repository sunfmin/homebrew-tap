class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.8"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.8/agent-cli-0.1.8-macos-universal.tar.gz"
    sha256 "2ba4c40e6f6304d910c470af088284cbf391c0ce68488af0a6b5921d517aefee"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.8/agent-cli-0.1.8-linux-arm64.tar.gz"
      sha256 "2c2c442676eff6732c37e58e5838fda0d91f90a4376356c12c1dd0343cdcabf8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.8/agent-cli-0.1.8-linux-x86_64.tar.gz"
      sha256 "722fb8b46154f2094efb483eda8f5262506d5c1a6b4f4195970a195ea4f040c2"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
