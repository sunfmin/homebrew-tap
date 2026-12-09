class TrotCli < Formula
  desc "trot-cli: explores, records and replays a product's flows for an AI agent, keeping them under qa/"
  homepage "https://github.com/sunfmin/trot-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.16/trot-cli-0.1.16-macos-arm64.tar.gz"
  sha256 "a1fc8d13452ed9df4db56cf5c8f1f48967db3fd93cf895fbd4b6fafff644f275"
  version "0.1.16"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
