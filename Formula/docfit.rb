class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.21/docfit-0.1.21-macos-universal.tar.gz"
  sha256 "9b6cd68ac9f54477979ae30773fa3a4eaa08dc92f2a5de071b0892c9f878d19d"
  version "0.1.21"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
