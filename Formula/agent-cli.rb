class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.48"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.48/agent-cli-0.1.48-macos-universal.tar.gz"
    sha256 "405a72fac40bf3ff9fbadcb640938b85ed021da9bf6dc6b54d139db3bd616640"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.48/agent-cli-0.1.48-linux-arm64.tar.gz"
      sha256 "8d55f3144f45e42541f0362642a562d5b6a8526d141d0bfa8baedbb9353422b7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.48/agent-cli-0.1.48-linux-x86_64.tar.gz"
      sha256 "cb4a0f97fe60adfd1924b1f145dab01b0835eda0cf7d3dc65898a41fccba8ae8"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
