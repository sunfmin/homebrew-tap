class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.46"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.46/agent-xcode-0.1.46-macos-universal.tar.gz"
    sha256 "daec3c23bf84c78ca650519cc44199282c1e702d2649569a01d414129aed40b8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.46/agent-xcode-0.1.46-linux-arm64.tar.gz"
      sha256 "d77335d2f2bc9f314998a95407882ad2991992fb8a5ff45f98c13264e5e75ed9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.46/agent-xcode-0.1.46-linux-x86_64.tar.gz"
      sha256 "321d5a4802147fbefc5844f9f42348a2051ba4fe7b63f980f97290f4286fd2ec"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
