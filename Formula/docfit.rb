class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.49/docfit-0.1.49-macos-universal.tar.gz"
  sha256 "b247936f592570be66deedcf5b3644a1af3d2ae0cf76977eb22fc9f4e87b66d1"
  version "0.1.49"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
