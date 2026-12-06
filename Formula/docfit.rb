class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.61/docfit-0.1.61-macos-universal.tar.gz"
  sha256 "8ede9f2c993147e52712a9dcb48cfa433071c9e41140adea99daf150e9bcd0ef"
  version "0.1.61"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
