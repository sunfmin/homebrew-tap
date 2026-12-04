class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.12"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.12/agent-cli-0.1.12-macos-universal.tar.gz"
    sha256 "f22ce11045a28afe9b8e5ee67724d8c346e5a2aa3503f62177cc0e10fe165d68"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.12/agent-cli-0.1.12-linux-arm64.tar.gz"
      sha256 "6179f90e57918104c21e17e2091b759dd0e391312ce075394e067bc5c68921f0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.12/agent-cli-0.1.12-linux-x86_64.tar.gz"
      sha256 "2c0bee140234d758dd261edbf3cc91c17e58ea53e26582735572668cb38a247e"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
