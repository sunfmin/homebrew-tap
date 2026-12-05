class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.7"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.7/agent-xcode-0.1.7-macos-universal.tar.gz"
    sha256 "4156362053b3570883df0f12c7e8ccb56f9c0e32f5ec19e470075fe945467f72"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.7/agent-xcode-0.1.7-linux-arm64.tar.gz"
      sha256 "2dbd10f3fe854bc87a39b93611a9140888b613515990dc2d32c1291c10affc1a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.7/agent-xcode-0.1.7-linux-x86_64.tar.gz"
      sha256 "e379e635e72bf91715a11194129c51e304f34b13524d76d21591491fd7085552"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
