class PstackCli < Formula
  desc "An unofficial CLI for agents using pstack to recall project decisions, compare benchmarks and verify changes."
  homepage "https://github.com/sunfmin/pstack-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/pstack-cli-v0.1.1/pstack-cli-0.1.1-macos-arm64.tar.gz"
  sha256 "369dc222f7ecb7f557d85f35d0b0abbea646b8f4337935d426b3433f27c2b60f"
  version "0.1.1"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "pstack-cli"
  end

  test do
    assert_equal "pstack-cli #{version}", shell_output("#{bin}/pstack-cli --version").strip
  end
end
