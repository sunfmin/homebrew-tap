class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.25"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.25/agent-xcode-0.1.25-macos-universal.tar.gz"
    sha256 "2fd07025c198d03a534168e5127e79265488bcdc1c82ffe52dfb953d9b110ad4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.25/agent-xcode-0.1.25-linux-arm64.tar.gz"
      sha256 "be7774f253275ba2cf0cbff5bff48b9baa64f2d94fbf2a094b0e5eeb1793b2c8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.25/agent-xcode-0.1.25-linux-x86_64.tar.gz"
      sha256 "d229b317d0f2c736cde00cba760f8e103c5c97ba028f0c8caa6e385935d00736"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
