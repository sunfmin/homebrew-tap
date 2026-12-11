class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.85"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.85/agent-xcode-0.1.85-macos-universal.tar.gz"
    sha256 "548856e7fef0b8e4c4cff4e9d714925f1477e9593dc173145319b86e974f9d09"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.85/agent-xcode-0.1.85-linux-arm64.tar.gz"
      sha256 "d0b675d4a39e71c376f8e512afc2396c56b8f1ceaaebd1184ede76ca6b567f41"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.85/agent-xcode-0.1.85-linux-x86_64.tar.gz"
      sha256 "b571581de3b7749e2c6a7f45313499bb6ef41b388da278c0086eb85b2916aff6"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
