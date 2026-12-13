class PstackCli < Formula
  desc "An unofficial CLI for agents using pstack to recall project decisions, compare benchmarks and verify changes."
  homepage "https://github.com/sunfmin/pstack-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/pstack-cli-v0.1.0/pstack-cli-0.1.0-macos-arm64.tar.gz"
  sha256 "dd814cb218a6e0eaa92f265a2344a9d0c91f91d1eb04b0ac5094b5d61f87ea87"
  version "0.1.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "pstack-cli"
  end

  test do
    assert_equal "pstack-cli #{version}", shell_output("#{bin}/pstack-cli --version").strip
  end
end
