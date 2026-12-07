class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.51"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.51/agent-cli-0.1.51-macos-universal.tar.gz"
    sha256 "97f61d422e88a384f215c8b2359038c75c409aa3cef3e2596ac8dba371359a51"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.51/agent-cli-0.1.51-linux-arm64.tar.gz"
      sha256 "a4fa5a806b5735ef7e7a961f8f7c21fbbc686f939343f0e51bdc785dd3d8aad5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.51/agent-cli-0.1.51-linux-x86_64.tar.gz"
      sha256 "a928e0d7e847005a62e5794dc0171331f005d342d18ada9823424ff7fcffb587"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
