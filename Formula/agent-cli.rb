class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.77"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.77/agent-cli-0.1.77-macos-universal.tar.gz"
    sha256 "1a2a21d18d5f5b467b125f0e66a28d7ae5c2f9db9bff4a6be4b1ad0e72ce561b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.77/agent-cli-0.1.77-linux-arm64.tar.gz"
      sha256 "fb25b23974e1faccef27f339599022129f0fe7b0430ff82c37dc5b563495667c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.77/agent-cli-0.1.77-linux-x86_64.tar.gz"
      sha256 "dd06cc4374f379b3f8f584663835f010a08515d4fbacd7a45c8068a7425a4e25"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
