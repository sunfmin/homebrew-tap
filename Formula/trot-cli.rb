class TrotCli < Formula
  desc "trot-cli: explores, records and replays a product's flows for an AI agent, keeping them under qa/"
  homepage "https://github.com/sunfmin/trot-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.26/trot-cli-0.1.26-macos-arm64.tar.gz"
  sha256 "af97762038e44912299c68ab586ae9d422c25ca69d813228c9f9e796418601d8"
  version "0.1.26"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
