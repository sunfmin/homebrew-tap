class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.47/docfit-0.1.47-macos-universal.tar.gz"
  sha256 "39152e8b29772f4e7cbeed7a3f59442bcb0ec1b82063da14c32d54c2ca615024"
  version "0.1.47"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
