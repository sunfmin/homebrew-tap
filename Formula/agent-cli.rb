class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.11"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.11/agent-cli-0.1.11-macos-universal.tar.gz"
    sha256 "1e0de7c2388c40558f71e46e9f650bb4288aa392ee2b1cf7d4db0a6f08b6d0eb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.11/agent-cli-0.1.11-linux-arm64.tar.gz"
      sha256 "a3f26b524f2e6be5770b40fadd4bb455812d39540a7530c126819832a7897e1c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.11/agent-cli-0.1.11-linux-x86_64.tar.gz"
      sha256 "1bfedc24cd019ace089a507ab1a83ce5193cb242a3dadaa9fd68beb3935cc18f"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
