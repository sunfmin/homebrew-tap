class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.42"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.42/agent-xcode-0.1.42-macos-universal.tar.gz"
    sha256 "1a4d436eadc8b6ed999b5e2c62e54c9199e75e46d04626b91655d68ed1aa89bc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.42/agent-xcode-0.1.42-linux-arm64.tar.gz"
      sha256 "6668090862da81701fd10c23cbbfa2c23cdaf2015f21eeebf74be5aebb132749"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.42/agent-xcode-0.1.42-linux-x86_64.tar.gz"
      sha256 "3031705bfdbd345941f31166d923894c4643a08027fe19a593421b3bdac84c5a"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
