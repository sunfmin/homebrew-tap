class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.54"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.54/agent-xcode-0.1.54-macos-universal.tar.gz"
    sha256 "aa81c2c99cd8021313582fafa7afb27219ea87a8607088cc3a38c1e5ef3879f6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.54/agent-xcode-0.1.54-linux-arm64.tar.gz"
      sha256 "ccb59d4e6fe4b8246e3448710d5bb9d39dbe9c635f3cd44e03b192bf4ff46fb4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.54/agent-xcode-0.1.54-linux-x86_64.tar.gz"
      sha256 "224ccb3aeca3cc7d0f54af9aed1be5abacc4e06d879abee7975c9954a6a1d8fe"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
