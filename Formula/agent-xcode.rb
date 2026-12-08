class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.72"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.72/agent-xcode-0.1.72-macos-universal.tar.gz"
    sha256 "b568c597ba99b09142e0c5c4508167aefadd8e7fd8a42d35f92bde2cdacc8864"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.72/agent-xcode-0.1.72-linux-arm64.tar.gz"
      sha256 "360940bf268fc1bc6aec479b5ad2ec2f4afd3aeccef615183907fb215e2e1ae6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.72/agent-xcode-0.1.72-linux-x86_64.tar.gz"
      sha256 "ba533859421a903c3f182adb921118f007e35fd73120622b0b9e454bff35c69b"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
