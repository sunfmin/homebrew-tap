class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.94"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.94/agent-xcode-0.1.94-macos-universal.tar.gz"
    sha256 "ffeb94c3592629de0f8600a1b1985e39bd063daa6fa091b10a41749186511c80"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.94/agent-xcode-0.1.94-linux-arm64.tar.gz"
      sha256 "9a87346c23480cc9c141f0fbb20ab6d8eabfab23eaf17af8a3491294b4645b4b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.94/agent-xcode-0.1.94-linux-x86_64.tar.gz"
      sha256 "d0405e125ff7d13dc716a9ed2828252dd82add214ed30f9e23751b9102709ab1"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
