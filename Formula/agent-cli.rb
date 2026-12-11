class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.82"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.82/agent-cli-0.1.82-macos-universal.tar.gz"
    sha256 "e725a30112dc4bfe335e9684b77c6de30a706b1f636212ef20aa571d9df21f64"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.82/agent-cli-0.1.82-linux-arm64.tar.gz"
      sha256 "bc65158e9973479030e1a99828f8614bff1ad79431276c64ede5044540ec5686"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.82/agent-cli-0.1.82-linux-x86_64.tar.gz"
      sha256 "55081883352f07715e66ef4455f719008092800927e483133f323271ffe6630c"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
