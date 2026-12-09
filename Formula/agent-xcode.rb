class AgentXcode < Formula
  desc "The agent-xcode binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/agent-xcode"
  version "0.1.78"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.78/agent-xcode-0.1.78-macos-universal.tar.gz"
    sha256 "b464edcafad99b9f2ddf6adeb6b9ec8681f9d7195d726a049b3692b0e401cda7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.78/agent-xcode-0.1.78-linux-arm64.tar.gz"
      sha256 "61d9e2b090bcb9d8f3f1ff1c13b7c12f6732763f9dbbde676aa5269303db3e06"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-xcode-v0.1.78/agent-xcode-0.1.78-linux-x86_64.tar.gz"
      sha256 "e8cf0d66a35fdf210fae4f5a3d0b5b55f1dbe73493113b4c59861a18c4f77542"
    end
  end

  def install
    bin.install "agent-xcode"
  end

  test do
    assert_equal "agent-xcode #{version}", shell_output("#{bin}/agent-xcode --version").strip
  end
end
