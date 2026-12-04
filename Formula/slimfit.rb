class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.84/slimfit-0.1.84-macos-universal.tar.gz"
  sha256 "30de99ca8ed76168dabcc0c1f9c13a028954217cf102413f3167f8689a3804c3"
  version "0.1.84"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
