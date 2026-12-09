class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.75"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.75/agent-xcode-0.1.75-macos-universal.tar.gz"
    sha256 "92c2f28a7f0621afb4868b7b35b785d5ad09de9e484e6165db13d628599f3810"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.75/agent-xcode-0.1.75-linux-arm64.tar.gz"
      sha256 "e32867e9a814437a692c35bb4f588ebc1858890c2df09959a3eaba3f49c4f6d1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.75/agent-xcode-0.1.75-linux-x86_64.tar.gz"
      sha256 "754be3c3de030e8f6f3e751bd66d2fe21308d385d8eb1b093bb40c3b07e1bd6c"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
