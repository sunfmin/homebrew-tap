class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.88"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.88/agent-xcode-0.1.88-macos-universal.tar.gz"
    sha256 "6861235ed6620583b032a3edc62d97b41850fd9860ecc9a386403bab9ac22cce"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.88/agent-xcode-0.1.88-linux-arm64.tar.gz"
      sha256 "1240f0dae86d297af843bf88cebf8c2e030122d8d4a2f18bdb474afa18280e98"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.88/agent-xcode-0.1.88-linux-x86_64.tar.gz"
      sha256 "aac553673f1b3924d71d893559092ead2dbc9d063fced717cc957e939c23feea"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
