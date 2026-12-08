class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.68"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.68/agent-xcode-0.1.68-macos-universal.tar.gz"
    sha256 "9811545623fd05b761b645496510f11a68e03284d67e844ef1ed4766d599e81d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.68/agent-xcode-0.1.68-linux-arm64.tar.gz"
      sha256 "a45c26206b52c5becdeac751f4243c14b44875c7f4a30b99f37ac4991d7f7ebf"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.68/agent-xcode-0.1.68-linux-x86_64.tar.gz"
      sha256 "3ef451302950b96be9d424f445b1a5c019981f770fd41144f8b2d5e8c7b953a8"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
