class PstackCli < Formula
  desc "An unofficial CLI for agents using pstack to recall project decisions, compare benchmarks and verify changes."
  homepage "https://github.com/sunfmin/pstack-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/pstack-cli-v0.1.3/pstack-cli-0.1.3-macos-arm64.tar.gz"
  sha256 "eb1b92ae2ae63898f2ae15a362b7386705d282687aedefafb7911b66c963bea2"
  version "0.1.3"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "pstack-cli"
  end

  test do
    assert_equal "pstack-cli #{version}", shell_output("#{bin}/pstack-cli --version").strip
  end
end
