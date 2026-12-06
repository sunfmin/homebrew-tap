class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.39"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.39/agent-cli-0.1.39-macos-universal.tar.gz"
    sha256 "c3296e73c6c9b8f82468b4d7ceaaae3557c09b8e0cf4695895f8ad2f2782704c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.39/agent-cli-0.1.39-linux-arm64.tar.gz"
      sha256 "cc823378e79634cc83fba1b8222978f858e48da46e716cc711596b8730eb0f74"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.39/agent-cli-0.1.39-linux-x86_64.tar.gz"
      sha256 "d9b54e28f7359a4b9bff506d48db69f3e4b83419d5a946203302344ec3ebe0c7"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
