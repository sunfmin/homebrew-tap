class AgentXcode < Formula
  # audience: agent
  desc "Builds, tests and render-checks Apple-platform apps through a gate agents run"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.97"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.97/agent-xcode-0.1.97-macos-universal.tar.gz"
    sha256 "c7c564808f9f82218b380ebb22397819bd4e6ca01f1c016f694313b90bdb14f9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.97/agent-xcode-0.1.97-linux-arm64.tar.gz"
      sha256 "37d3bd22e31b180065fa7be7be5f0d1f3ffe4824e5ee4f0468d4d6be6a98090f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.97/agent-xcode-0.1.97-linux-x86_64.tar.gz"
      sha256 "4e551478374e3efb9517e55a8fa050cce7211b54001523241a7484115d158142"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
