class TrotCli < Formula
  # audience: agent
  desc "Explores, records and replays a product's flows for regression QA"
  homepage "https://github.com/sunfmin/trot-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.29/trot-cli-0.1.29-macos-arm64.tar.gz"
  sha256 "fe229ba0ba7b4c5c389138d7d245200f3fee1be6670ffd0ceee044c0338a52b8"
  version "0.1.29"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
