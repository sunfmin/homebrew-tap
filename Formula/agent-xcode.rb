class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.51"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.51/agent-xcode-0.1.51-macos-universal.tar.gz"
    sha256 "5e2e92196049c8977db3c4664be6ea754f7044fc5225b1ec3b5df469985ba8c2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.51/agent-xcode-0.1.51-linux-arm64.tar.gz"
      sha256 "29fcfde618a7efbf9a032cf2541c8da5aebdf480ef73126177bc9cf51355be2f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.51/agent-xcode-0.1.51-linux-x86_64.tar.gz"
      sha256 "295aa453061582595c69787b98b4631bb5597badb7b85d747103ab3414239325"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
