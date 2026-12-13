class PstackCli < Formula
  desc "An unofficial CLI for agents using pstack to recall project decisions, compare benchmarks and verify changes."
  homepage "https://github.com/sunfmin/pstack-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/pstack-cli-v0.1.2/pstack-cli-0.1.2-macos-arm64.tar.gz"
  sha256 "b22142c5fbfb97be6ee5fe9ab7f22a01ff3ef1da2ac7bfb84a5da6bdc8b9f375"
  version "0.1.2"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "pstack-cli"
  end

  test do
    assert_equal "pstack-cli #{version}", shell_output("#{bin}/pstack-cli --version").strip
  end
end
