class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.49"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.49/agent-xcode-0.1.49-macos-universal.tar.gz"
    sha256 "769e68661a4c24a2c9ae1b03a8006f3a45f2b643a0345d25e173a5c4ab93b1b4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.49/agent-xcode-0.1.49-linux-arm64.tar.gz"
      sha256 "55241983e3bc70c4525ace486e14826e551e66d600274ca6e46c3d2b6c165cbd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.49/agent-xcode-0.1.49-linux-x86_64.tar.gz"
      sha256 "5597853ba8155f84759253f549beba6fe0c7277bc64de8822dfa77d6e32c365e"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
