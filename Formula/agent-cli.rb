class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.53"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.53/agent-cli-0.1.53-macos-universal.tar.gz"
    sha256 "a6a694fb1f61b15593a9949a94fbc4c7f2b26160578f31305dae3d81399683e6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.53/agent-cli-0.1.53-linux-arm64.tar.gz"
      sha256 "475466bf99a082f1dc64b771873b54658be5e89b0bf441225664175acf226fc6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.53/agent-cli-0.1.53-linux-x86_64.tar.gz"
      sha256 "1048ccb80ca644babc9ce011f08dcadfc0d69d2ea0ac36b43b1d345ad787e090"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
