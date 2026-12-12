class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.85"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.85/agent-cli-0.1.85-macos-universal.tar.gz"
    sha256 "0e2ccb52e11f4244d635e6417251182524e9ceb866e95e9f9bc6048c2e4980b6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.85/agent-cli-0.1.85-linux-arm64.tar.gz"
      sha256 "3f800eee419aef8536e3013f9ab733d20a888dec9fd1b139bb8a94a060796b2c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.85/agent-cli-0.1.85-linux-x86_64.tar.gz"
      sha256 "2bcec8cf7c86f510f27100f371b5433e0767a5e803fbf63754c931e497b35f51"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
