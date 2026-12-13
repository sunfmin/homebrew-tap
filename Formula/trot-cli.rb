class TrotCli < Formula
  desc "trot-cli: explores, records and replays a product's flows for an AI agent, keeping them under qa/"
  homepage "https://github.com/sunfmin/trot-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.27/trot-cli-0.1.27-macos-arm64.tar.gz"
  sha256 "9960ff8092b2d82900ba301f717564319904493c87e0ec02466f667d7dd495a7"
  version "0.1.27"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
