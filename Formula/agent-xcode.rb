class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.29"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.29/agent-xcode-0.1.29-macos-universal.tar.gz"
    sha256 "f8ccfb1c8a941ad217a63c4d3a0a4ab985f77635fb51c9eda9fec6c69e1527eb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.29/agent-xcode-0.1.29-linux-arm64.tar.gz"
      sha256 "4808551513d0ea5a2c0259ce29ab8cc0c7dcbfd0b85992478f57734de9d223c3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.29/agent-xcode-0.1.29-linux-x86_64.tar.gz"
      sha256 "b3e01a433350db685a43476d0bd9480069d884a20753e724f75561b6d28f3a65"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
