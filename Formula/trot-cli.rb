class TrotCli < Formula
  # audience: agent
  desc "Explores, records and replays a product's flows for regression QA"
  homepage "https://github.com/sunfmin/trot-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.30/trot-cli-0.1.30-macos-arm64.tar.gz"
  sha256 "5784a7f23940fa7249157b8ef0040062c9f81abd5d463308250cde4a28cf431d"
  version "0.1.30"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
