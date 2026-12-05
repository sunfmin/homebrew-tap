class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.19"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.19/agent-cli-0.1.19-macos-universal.tar.gz"
    sha256 "2f3676a8d705630190f8de033030b2eb48bd383bfe8b7871723b8b901bcf76eb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.19/agent-cli-0.1.19-linux-arm64.tar.gz"
      sha256 "b86ef6df0eed8751885021b7a0bbb2e9aca017835a70f2ecd6a40c4e64395f55"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.19/agent-cli-0.1.19-linux-x86_64.tar.gz"
      sha256 "67a8e227d77b726b967b5cafd380515b4d8769428512f65c8def634428b0b9b8"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
