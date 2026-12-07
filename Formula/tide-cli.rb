class TideCli < Formula
  desc "tide-cli: agent-cli for MoonBit, the rules and the generator of command-line tools read first by an AI agent"
  homepage "https://github.com/sunfmin/tide-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.18/tide-cli-0.1.18-macos-arm64.tar.gz"
  sha256 "8549ea54a51bfac10109ebd2fa59d043e0f296c070e6df7811e458ca3f0a8abe"
  version "0.1.18"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
