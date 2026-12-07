class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.78/docfit-0.1.78-macos-universal.tar.gz"
  sha256 "13a48ea29f22aa704ac174ea3cdf04e5204e22a1111b9120fcf93545ae1b047d"
  version "0.1.78"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
