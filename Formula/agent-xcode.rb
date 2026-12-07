class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.48"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.48/agent-xcode-0.1.48-macos-universal.tar.gz"
    sha256 "5af003f4a607dff42e11bdf131950c839afba2540a80b3d7660710c7fd400e81"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.48/agent-xcode-0.1.48-linux-arm64.tar.gz"
      sha256 "f885014f36d4b081ea63bf27f68ba62713da3a4057ffa87713f9c494c1e0d0a9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.48/agent-xcode-0.1.48-linux-x86_64.tar.gz"
      sha256 "567ca1a15e72470a8c670bdc214fba87dba6e77e98ee986dac7c6da0251216d3"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
