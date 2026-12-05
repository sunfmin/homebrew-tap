class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.20"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.20/agent-xcode-0.1.20-macos-universal.tar.gz"
    sha256 "6fc76d0c5611e91446fa0805a544ac09d8eab530e79ab04d0f60bba105036502"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.20/agent-xcode-0.1.20-linux-arm64.tar.gz"
      sha256 "65640bbdfb31ea4ab983c636804d8b48920b9db022322ae8766fe9434b6d204b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.20/agent-xcode-0.1.20-linux-x86_64.tar.gz"
      sha256 "5adb9e8cf8e0b1d69b6facfe94d1fb0f8c6c7232d9e610dff86a72fe5b4a9cf1"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
