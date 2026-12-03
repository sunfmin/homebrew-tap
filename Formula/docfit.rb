class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.25/docfit-0.1.25-macos-universal.tar.gz"
  sha256 "f75d97e9c7ad60a7c4ac9952002b31602317fed168938cff79a9ae2ce52f4420"
  version "0.1.25"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
