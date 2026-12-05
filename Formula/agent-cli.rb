class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.23"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.23/agent-cli-0.1.23-macos-universal.tar.gz"
    sha256 "51746a1ee759f5f29fbf9c98162dc3e40a319160a9cc793024c3371a227134ec"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.23/agent-cli-0.1.23-linux-arm64.tar.gz"
      sha256 "30757a8401b40490e64caa9edf3497602b68053f2637f0539b89be65a5f2af96"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.23/agent-cli-0.1.23-linux-x86_64.tar.gz"
      sha256 "1c5997fc9a81403b706750bc8821c6d1aa09abdce101ff7a3eaae6fdf51eed33"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
