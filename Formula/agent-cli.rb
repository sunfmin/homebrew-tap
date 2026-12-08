class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.63"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.63/agent-cli-0.1.63-macos-universal.tar.gz"
    sha256 "80ac8b3a6ac91708108535115b4fe816ce894918b62dba25cd4ebaa85d451093"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.63/agent-cli-0.1.63-linux-arm64.tar.gz"
      sha256 "bc0e76997cddc0c0e8a9c1811512ca9b80b5aedbc8955af02b5c3f43736bdbac"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.63/agent-cli-0.1.63-linux-x86_64.tar.gz"
      sha256 "a1b43336d40fcf85e95adb2d8a9b25bbf882ba2295cf167db8767b8806e1062e"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
