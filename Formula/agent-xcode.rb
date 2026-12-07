class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.47"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.47/agent-xcode-0.1.47-macos-universal.tar.gz"
    sha256 "7cd79c4e6397fb7a2402375dd3b84dfcdf915de3fec0a8b8242ee13fd712c712"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.47/agent-xcode-0.1.47-linux-arm64.tar.gz"
      sha256 "48554da7caadc1e147141181695dcbecfbabbb3e76d5aebe74e9ec98dfa2d08e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.47/agent-xcode-0.1.47-linux-x86_64.tar.gz"
      sha256 "2f367a80f354bf5b5569790ad4de43861972d0aaef18203dc8b73d9ca3187c3a"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
