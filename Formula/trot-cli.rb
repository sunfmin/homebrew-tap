class TrotCli < Formula
  desc "trot-cli: explores, records and replays a product's flows for an AI agent, keeping them under qa/"
  homepage "https://github.com/sunfmin/trot-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.23/trot-cli-0.1.23-macos-arm64.tar.gz"
  sha256 "376372cb0879876b786261ef74f357341c8dce15bca3e09e28f836709e294f36"
  version "0.1.23"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
