class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.16"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.16/agent-xcode-0.1.16-macos-universal.tar.gz"
    sha256 "4ee0e772cc0be47a7563472ef3b333a5e1d481dd340fd5e9abfba10161ffcbf8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.16/agent-xcode-0.1.16-linux-arm64.tar.gz"
      sha256 "9f4c3c5bf31bceb66a2e37d80bc192a48bfb979b33198378906108bd2d07767c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.16/agent-xcode-0.1.16-linux-x86_64.tar.gz"
      sha256 "817cde0a4940c098bf09dc1dc94416089067e5a4d1ad014ede6af9038f3bde0f"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
