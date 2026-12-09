class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.73"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.73/agent-xcode-0.1.73-macos-universal.tar.gz"
    sha256 "dc248cbebc4d2cb937e57ed2059064b35f18b1a48bd08134104bcdb41f0c6a46"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.73/agent-xcode-0.1.73-linux-arm64.tar.gz"
      sha256 "a2ea8c04d094d0065ebdfa169f582c54d64d3d377d38ddb1efcdb4d98aa16675"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.73/agent-xcode-0.1.73-linux-x86_64.tar.gz"
      sha256 "c4bbece11bb332dd0601fe7a6ea2aa931cfc5e0fa3b6ef658706f77b775d1b22"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
