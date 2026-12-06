class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.36"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.36/agent-cli-0.1.36-macos-universal.tar.gz"
    sha256 "1b4501d06ca7cfa0667c945159e31e258ec0a008cd8d3c929d6569b8fd6512dc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.36/agent-cli-0.1.36-linux-arm64.tar.gz"
      sha256 "b18946353a63acc1441562f36c8a944fe0e74be6a5e904c2de9d5d4b12eae063"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.36/agent-cli-0.1.36-linux-x86_64.tar.gz"
      sha256 "d502a5754ab544264b0ece003c0cca4f0c78fb6b1570ec0657919a56cf0e4780"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
