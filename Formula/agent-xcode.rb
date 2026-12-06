class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.33"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.33/agent-xcode-0.1.33-macos-universal.tar.gz"
    sha256 "2c8cf9dd00064510773c18508ca228ca143216d279c3103457b2c8e7b5e6358d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.33/agent-xcode-0.1.33-linux-arm64.tar.gz"
      sha256 "6b620c5b695cf22c58ee998496dedaa6fd227177bb7ec5ffa7a63c1b24281f6e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.33/agent-xcode-0.1.33-linux-x86_64.tar.gz"
      sha256 "3f986a8b89e5910ab2aa21acba524d2069d1a57a11e6fee520135e9097d478b8"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
