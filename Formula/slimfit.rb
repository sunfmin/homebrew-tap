class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.177/slimfit-0.1.177-macos-universal.tar.gz"
  sha256 "4bd72a22423b25d3786f38b3ef89112b80667ae9a58e70920fda6754471b8539"
  version "0.1.177"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
