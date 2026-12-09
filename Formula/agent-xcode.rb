class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.76"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.76/agent-xcode-0.1.76-macos-universal.tar.gz"
    sha256 "9d4d998e6e0a330e6d70310fbd521fa18375e3d967f2f03ddbfe424564f5a18f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.76/agent-xcode-0.1.76-linux-arm64.tar.gz"
      sha256 "06b42d9041216d39eb49ec0bc3a5913cf308b80c4fdce52771d672f2d53add07"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.76/agent-xcode-0.1.76-linux-x86_64.tar.gz"
      sha256 "6255910607775ce85ba938d1b7cc886f6e5c0ae2f59a1197e31fb4f2099bfe3d"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
