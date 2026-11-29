class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.11/docfit-0.1.11-macos-universal.tar.gz"
  sha256 "9176d0d1af98fb615562e0df34135933a580be855e48fcd77a820bc2c42f296b"
  version "0.1.11"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
