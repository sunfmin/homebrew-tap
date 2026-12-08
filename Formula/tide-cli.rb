class TideCli < Formula
  desc "tide-cli: agent-cli for MoonBit, the rules and the generator of command-line tools read first by an AI agent"
  homepage "https://github.com/sunfmin/tide-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.27/tide-cli-0.1.27-macos-arm64.tar.gz"
  sha256 "7897e949e3bb3201a74afa8d56e0fd0875031b3df5be3bb2f350825188cdbcb9"
  version "0.1.27"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
