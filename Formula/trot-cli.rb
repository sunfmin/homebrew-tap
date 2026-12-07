class TrotCli < Formula
  desc "trot-cli: explores, records and replays a product's flows for an AI agent, keeping them under qa/"
  homepage "https://github.com/sunfmin/trot-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.2/trot-cli-0.1.2-macos-arm64.tar.gz"
  sha256 "7b25d2fc43103dc24a33d50860eb8a053ebb8c961e9e1d7c729cc637263f9c0d"
  version "0.1.2"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
