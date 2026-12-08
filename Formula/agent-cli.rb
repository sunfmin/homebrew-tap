class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.72"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.72/agent-cli-0.1.72-macos-universal.tar.gz"
    sha256 "711c2bb9663631f334c89fac8b080171901213dedef9c1098ab661355136ed56"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.72/agent-cli-0.1.72-linux-arm64.tar.gz"
      sha256 "4336d92be91e235e3c2862ed64e19e05b53f951efebe858ca88ef64a868f4082"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.72/agent-cli-0.1.72-linux-x86_64.tar.gz"
      sha256 "aa5f0358bb1668611831e8482bdfbe3558e0aa10534ae6fd91bacb69c0f8ae1d"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
