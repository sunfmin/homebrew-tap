class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.28"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.28/agent-xcode-0.1.28-macos-universal.tar.gz"
    sha256 "c0772092aa05dd739687abc24d37a28cbbd97bc7fc8b57395389fccd4c20e028"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.28/agent-xcode-0.1.28-linux-arm64.tar.gz"
      sha256 "cdca908d3f53a86ff6c4cb594759e5c09f43f5bc1f6943a7665084cb1639fb65"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.28/agent-xcode-0.1.28-linux-x86_64.tar.gz"
      sha256 "5971c70215379ce5359c9a29a26e6908f46e57e89a9319287b31c252bbe14b50"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
