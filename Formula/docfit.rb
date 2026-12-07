class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.76/docfit-0.1.76-macos-universal.tar.gz"
  sha256 "f5c28bb62899bc10f861352a5e117995decbb6cbad0845eef1600174a7f39327"
  version "0.1.76"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
