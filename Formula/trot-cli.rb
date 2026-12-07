class TrotCli < Formula
  desc "trot-cli: explores, records and replays a product's flows for an AI agent, keeping them under qa/"
  homepage "https://github.com/sunfmin/trot-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.3/trot-cli-0.1.3-macos-arm64.tar.gz"
  sha256 "befe803c894e1795ba92f45c83ff7824a6afdf4cf54fd786c03d740ac380863b"
  version "0.1.3"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
