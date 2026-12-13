class TrotCli < Formula
  desc "trot-cli: explores, records and replays a product's flows for an AI agent, keeping them under qa/"
  homepage "https://github.com/sunfmin/trot-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.21/trot-cli-0.1.21-macos-arm64.tar.gz"
  sha256 "a1f55b862a86b09f9f0d8382f5d3fbc74a5154bfd97c14dd5bb05c562c329585"
  version "0.1.21"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
