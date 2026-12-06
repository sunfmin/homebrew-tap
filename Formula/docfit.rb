class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.56/docfit-0.1.56-macos-universal.tar.gz"
  sha256 "8fda42c02f2e42b6c2ad0dad46bbf42d9660aeff282089bbdbf30d9a6f1828a3"
  version "0.1.56"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
