class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.67"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.67/agent-cli-0.1.67-macos-universal.tar.gz"
    sha256 "4a1cc6532d01fef3285ccad50490a88b4c4c9d81a9e86c426fe8cb2df3d9b6c6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.67/agent-cli-0.1.67-linux-arm64.tar.gz"
      sha256 "5db9da1c1d7129b108bb01ec7ccc0a06f7f71c37c35100a57240c2f811f8571d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.67/agent-cli-0.1.67-linux-x86_64.tar.gz"
      sha256 "fba8473ca7347131225686f6c4e0f7a0a7882fcb9a2b1d16a0125f954181a8c0"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
