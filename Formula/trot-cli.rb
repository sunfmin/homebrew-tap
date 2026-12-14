class TrotCli < Formula
  # audience: agent
  desc "Explores, records and replays a product's flows for regression QA"
  homepage "https://github.com/sunfmin/trot-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.28/trot-cli-0.1.28-macos-arm64.tar.gz"
  sha256 "26d0ace3b71c2fcb51516c28671a73c55d0dc980aafd6493b4ed531195cf1edc"
  version "0.1.28"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
