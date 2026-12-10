class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.82"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.82/agent-xcode-0.1.82-macos-universal.tar.gz"
    sha256 "6003daaa5f71f8ed78d25bc578d60941b592c96d5d91136f92fc32aaa9df741c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.82/agent-xcode-0.1.82-linux-arm64.tar.gz"
      sha256 "f151ddf60d395a5fde792b1ca0b22fb2521236cdd830002b381829df9cab9482"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.82/agent-xcode-0.1.82-linux-x86_64.tar.gz"
      sha256 "87e13e939ab6bed6f2ce0cd43383e95ce539452603f77ab612ec9347c7c11526"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
