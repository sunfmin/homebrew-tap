class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.5"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.5/agent-xcode-0.1.5-macos-universal.tar.gz"
    sha256 "418236ede4fde59576d382e31d22f798f463c746ec30f3b938d209fa4effca5f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.5/agent-xcode-0.1.5-linux-arm64.tar.gz"
      sha256 "3dc636374454a32826d7ba60fc27cc5493841d60b405afff43c501c337186e8d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.5/agent-xcode-0.1.5-linux-x86_64.tar.gz"
      sha256 "5823459ba339220a9db9c9be791fabbb7f6256a49128b482f42df5a3f2d0bc61"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
