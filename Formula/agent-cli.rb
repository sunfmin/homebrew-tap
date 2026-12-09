class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.73"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.73/agent-cli-0.1.73-macos-universal.tar.gz"
    sha256 "9eb0c4d1acd4c7c74d7c742a584659817be6ab019962149dff4839fba0bdb1b2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.73/agent-cli-0.1.73-linux-arm64.tar.gz"
      sha256 "0c580623884e5ae1458b4e655e20698b4a7deb79d215e56dc163956c066d3c7a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.73/agent-cli-0.1.73-linux-x86_64.tar.gz"
      sha256 "6bef84c222a14c66b8336b92753f712b5db5af1e62356028df26b9bab84bcfaf"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
