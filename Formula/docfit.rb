class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.43/docfit-0.1.43-macos-universal.tar.gz"
  sha256 "160fb56ebd1ae441c21cce3a353298a3e2e1e36cfb3e395332ae274b1e7bad15"
  version "0.1.43"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
