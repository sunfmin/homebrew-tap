class TrotCli < Formula
  desc "trot-cli: explores, records and replays a product's flows for an AI agent, keeping them under qa/"
  homepage "https://github.com/sunfmin/trot-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.24/trot-cli-0.1.24-macos-arm64.tar.gz"
  sha256 "6ab9663037c96af73c77ced4f0d4f816741dca90ada1b57af9c6a05a52573c8b"
  version "0.1.24"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
