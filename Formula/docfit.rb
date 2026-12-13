class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.115/docfit-0.1.115-macos-universal.tar.gz"
  sha256 "8db75506d956461bfb44769925239b10fe34bd0c0eb1f69fd5572986d8c9487d"
  version "0.1.115"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
