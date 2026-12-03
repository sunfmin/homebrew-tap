class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.0/agent-cli-0.1.0-macos-universal.tar.gz"
    sha256 "b1beb838b746ce0f49d52b893f26eacace3a23cff0795744a3ef4b2bb931c17a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.0/agent-cli-0.1.0-linux-arm64.tar.gz"
      sha256 "93c9857b13704198cc24b984109b9df264af54198174b274764eb445842070fa"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.0/agent-cli-0.1.0-linux-x86_64.tar.gz"
      sha256 "005bb1a3584e87fd8e5e4d7ecbf6419b3afe37332a4e1e09c98c1db64eb9ac7d"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
