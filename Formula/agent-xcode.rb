class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.47"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.47/agent-xcode-0.1.47-macos-universal.tar.gz"
    sha256 "dc22b47006534d225d8d3021d110faf84ee66b3f52b6aa8ffc6d70d3730348f1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.47/agent-xcode-0.1.47-linux-arm64.tar.gz"
      sha256 "5c189bbcaf10b5d05d22b415f43ad4cbc74c4593363fa5af01706275ab840e90"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.47/agent-xcode-0.1.47-linux-x86_64.tar.gz"
      sha256 "fc599d8f7e14803e8a884f659d9fafdedebc2a0531ac0c07aa3506f11c62b935"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
