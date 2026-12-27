class AgentCli < Formula
  desc "Rules and generator for Rust CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.117"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.117/agent-cli-0.1.117-macos-universal.tar.gz"
    sha256 "2f3eca6bed836520affcad6cc30b163757e7bfc7622e3e17b3730d44bd9c127a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.117/agent-cli-0.1.117-linux-arm64.tar.gz"
      sha256 "14ae0d250f6de27f7ce5b69761384c4ac527c8c70d14e0ea5d5efb6c1f7bff1a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.117/agent-cli-0.1.117-linux-x86_64.tar.gz"
      sha256 "f0ece3909e06d24caf7b6f9963bc424a29c145f7ab7c2f68de62b18e3f90ee8e"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
