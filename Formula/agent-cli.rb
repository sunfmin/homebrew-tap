class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.60"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.60/agent-cli-0.1.60-macos-universal.tar.gz"
    sha256 "1d292a2f4f545b52935ab3ce5aa89ba393a5dad990fda070534503bdb5a2b256"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.60/agent-cli-0.1.60-linux-arm64.tar.gz"
      sha256 "02f838d76f8e619f5fcfedd5157d6a268881f0b9cfa6a4f71ad567bcacaa11df"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.60/agent-cli-0.1.60-linux-x86_64.tar.gz"
      sha256 "50550ad2e5c6922459adacdbac3f68639b081998b11c0b5b9340453e560b8470"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
