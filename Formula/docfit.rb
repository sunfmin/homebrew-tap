class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.102/docfit-0.1.102-macos-universal.tar.gz"
  sha256 "f4e819b14ad27a1d82c76d000165f8d10d237c508f9738bdacfcbab8d9402c5e"
  version "0.1.102"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
