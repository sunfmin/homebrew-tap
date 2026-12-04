class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.6"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.6/agent-xcode-0.1.6-macos-universal.tar.gz"
    sha256 "c06ab86e4c2593ca534c52135819c55f085ef8b8e9c269431c04176261ee2d26"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.6/agent-xcode-0.1.6-linux-arm64.tar.gz"
      sha256 "30ee0271ed579cc945b4901f7e19544965073cebe26e13271f11bf673467d0ed"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.6/agent-xcode-0.1.6-linux-x86_64.tar.gz"
      sha256 "eee34857b155436909460c8ecf5c3452f95a5652ba40b875e56add1fa8d52a9c"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
