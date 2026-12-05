class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.25"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.25/agent-cli-0.1.25-macos-universal.tar.gz"
    sha256 "b4336abadb11db14b36b7007cd19a99814b82a596417030e9b73b12d79ff36ed"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.25/agent-cli-0.1.25-linux-arm64.tar.gz"
      sha256 "422f8776c9e1aaf81f28bc2a0f2392170b91ac9b62bb97d5faff4ef417511dbf"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.25/agent-cli-0.1.25-linux-x86_64.tar.gz"
      sha256 "e70349b62980d6d92ac874cf1a620353c5219f8d75b41339694a1224d7f8eb73"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
