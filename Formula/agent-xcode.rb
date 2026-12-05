class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.12"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.12/agent-xcode-0.1.12-macos-universal.tar.gz"
    sha256 "c37605c90efe318a7eb6e994c0e7af39c858e41a9fe22897a792d3bb07c4671b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.12/agent-xcode-0.1.12-linux-arm64.tar.gz"
      sha256 "c9f99430ec8a6baedf0e139cedcc5918dc2410d8dca970c88ba8350b7507d8a6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.12/agent-xcode-0.1.12-linux-x86_64.tar.gz"
      sha256 "9261e12fc08ac315e571216a0d24f64d436f1985c50c9d0e735f358d63321fbd"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
