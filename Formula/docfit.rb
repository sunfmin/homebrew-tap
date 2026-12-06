class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.59/docfit-0.1.59-macos-universal.tar.gz"
  sha256 "fcb237cc94088091b0e6afcf0b211f0047781faec146055d2e5ac977ff9169c2"
  version "0.1.59"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
