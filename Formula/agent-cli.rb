class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.6"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.6/agent-cli-0.1.6-macos-universal.tar.gz"
    sha256 "b506228ae49174aae23b66e5397ca7c5d4c2b6b2ebee65f5d8d0d139dc6170f1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.6/agent-cli-0.1.6-linux-arm64.tar.gz"
      sha256 "ee5a2b695cca95540e192eb2d05ecfe25d73eda1beb07b76b66961c34af97b28"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.6/agent-cli-0.1.6-linux-x86_64.tar.gz"
      sha256 "0337bb969192020d99149a5619d6d62b6d3ff62ee314220dc2f425bf0c84ebaa"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
