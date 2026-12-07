class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.46"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.46/agent-cli-0.1.46-macos-universal.tar.gz"
    sha256 "9a739bff356007a3d1adf59f3f1fe3c6aa1ae40160fc4d2676434d5f8b9d9456"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.46/agent-cli-0.1.46-linux-arm64.tar.gz"
      sha256 "9f5b5226291361f8adf6647a19aa0038e27d84718748ae90b2cddc9b21e4b099"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.46/agent-cli-0.1.46-linux-x86_64.tar.gz"
      sha256 "bf463228ab9252fac33e8431f9315c54e148e645299337f9c9401aa79f23b88c"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
