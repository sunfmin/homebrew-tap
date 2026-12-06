class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.39"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.39/agent-xcode-0.1.39-macos-universal.tar.gz"
    sha256 "ebf28e39dce76228e33ae2dd683478969059d0f29bc9660a480844fd8fd333b3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.39/agent-xcode-0.1.39-linux-arm64.tar.gz"
      sha256 "a95eb830ee9a190a787d49a00ade06e5b0663a86236d129bf6d936b99ae51bd5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.39/agent-xcode-0.1.39-linux-x86_64.tar.gz"
      sha256 "0128850952e9a964d24fa584f00e02c6a9a55b1bab6c9691514f31bb3341b0fd"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
