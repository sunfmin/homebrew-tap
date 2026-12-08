class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.92/docfit-0.1.92-macos-universal.tar.gz"
  sha256 "f4c3d6cec64360f67d840cb4b6d7bcf6428f4c61126326153c136b2763483520"
  version "0.1.92"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
